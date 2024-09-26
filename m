From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: packaging fixes
Date: Thu, 26 Sep 2024 13:32:41 +0000
Message-ID: <341161.rc1777088796@nixpkgs.nixlore.dev>
In-Reply-To: <341161.rc1755459577@nixpkgs.nixlore.dev>
References: <341161@nixpkgs.nixlore.dev> <341161.rc1755459577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341161#discussion_r1777088796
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

> I don't think I understand: are you saying the patches are currently being applied twice? If so, please elaborate.

There are two derivations: the Go module fetch one, which builds the vendor directory, and the actual build.
`patches` and `postPatch` are applied in both. The overhead is pretty negligible though, and every other Go module fetch derivation does the same wrt `patches`.
