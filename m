From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: packaging fixes
Date: Thu, 12 Sep 2024 06:42:45 +0000
Message-ID: <341161.rc1756226157@nixpkgs.nixlore.dev>
In-Reply-To: <341161.rc1755459577@nixpkgs.nixlore.dev>
References: <341161@nixpkgs.nixlore.dev> <341161.rc1755459577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341161#discussion_r1756226157
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -52,30 +52,6 @@ let
> [...]
> -    patch: hash:
> -    fetchpatch {
> -      url = "file://${src}/llm/patches/${patch}";
> -      inherit hash;
> -      stripLen = 1;
> -      extraPrefix = "llm/llama.cpp/";
> -    };
> -

It *might* be worth putting the patch hook as prePatch or postUnpack rather than postPatch if we expect to apply patches of our own, or even in the postFetch of the src derivation, so that we can treat the loose patches as just an unfortunate distribution detail of the upstream source, not unlike the submodule itself.

Sticking it in postFetch would have the tiny bonus of not applying them in both the module fetch and the actual build, but that's a negligible difference and could be solved the same way as the actual build.
