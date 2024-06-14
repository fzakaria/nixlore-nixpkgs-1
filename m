From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Fri, 14 Jun 2024 19:37:08 +0000
Message-ID: <318872.rc1640261652@nixpkgs.nixlore.dev>
In-Reply-To: <318872.rc1638598234@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.rc1638598234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1640261652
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

Done. I tried moving it to `writeTextFile` but that caused an infinite recursion.. 🤷‍♀️ so I've left it here.
