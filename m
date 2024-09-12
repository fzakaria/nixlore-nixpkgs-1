From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: packaging fixes
Date: Thu, 12 Sep 2024 19:50:21 +0000
Message-ID: <341161.rc1757494208@nixpkgs.nixlore.dev>
In-Reply-To: <341161.rc1755459577@nixpkgs.nixlore.dev>
References: <341161@nixpkgs.nixlore.dev> <341161.rc1755459577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341161#discussion_r1757494208
X-GitHub-Login: abysssol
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

If you want to move the contents of `postPatch` to `postFetch`, I'd be totally fine with that; I can't think of any reason not to.

> Sticking it in postFetch would have the tiny bonus of not applying them in both the module fetch and the actual build

I don't think I understand: are you saying the patches are currently being applied twice? If so, please elaborate.
