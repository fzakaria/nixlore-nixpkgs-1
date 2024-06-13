From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Thu, 13 Jun 2024 18:44:16 +0000
Message-ID: <318872.rc1638729143@nixpkgs.nixlore.dev>
In-Reply-To: <318872.rc1638598234@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.rc1638598234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1638729143
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -127,7 +127,14 @@ rec {
> [...]
>    # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
> -  writeText = name: text: writeTextFile { inherit name text; };
> +  writeText = name: text: writeTextFile {
> +    inherit name text;
> +    derivationArgs = rec {
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      outputHash = builtins.hashString outputHashAlgo (builtins.toString text);

This was my original approach but it breaks a test which passes a derivation as the text, and relies on implicit toString functionality somewhere to convert it to its string representation. builtins.hashString is less forgiving and requires the input to already be a string. I'll try and find it again and add a comment instead.
