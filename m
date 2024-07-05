From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Fri, 05 Jul 2024 08:51:50 +0000
Message-ID: <324659.rc1666533310@nixpkgs.nixlore.dev>
In-Reply-To: <324659.patch.ef732278c71d@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.patch.ef732278c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1666533310
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -156,8 +165,7 @@ goBuild ((lib.optionalAttrs enableRocm {
>    ] ++ lib.optionals (enableRocm || enableCuda) [
>      makeWrapper
>      autoAddDriverRunpath
> -  ] ++ lib.optionals stdenv.isDarwin
> -    metalFrameworks;
> +  ];

From what I remember, the metal frameworks needed to be in both `nativeBuildInputs` and `buildInputs` for `ollama` to build right on darwin/macos. See [this comment](https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947591413) after I tried moving them from `nativeBuildInputs` to `buildInputs`.

If you really want to leave this in, we'll need to verify that ollama works right on darwin, but I think this change should be removed.
