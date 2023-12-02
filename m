From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: 0.7.1 -> 0.8.0
Date: Sat, 02 Dec 2023 23:15:41 +0000
Message-ID: <265937.rc1412893887@nixpkgs.nixlore.dev>
In-Reply-To: <265937.rc1412871269@nixpkgs.nixlore.dev>
References: <265937@nixpkgs.nixlore.dev> <265937.rc1412871269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265937#discussion_r1412893887
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -16,29 +16,28 @@ rustPlatform.buildRustPackage {
> [...]
> -    # Let only nix strip the binary by disabling cargo's `strip = true`, like buildRustPackage does.
> +    # Let only nix strip the binary by disabling cargo's `strip = true`, like
> +    # buildRustPackage does when not using just's setup hooks.
>      sed -i '/strip[[:space:]]*=[[:space:]]*true/s/true/false/' ./Cargo.toml
>    '';
>  
>    preBuild = ''
> +    # Used instead of justFlags because of spaces on MANIFEST_OPTS.

_It's fun when everything is eventually solved in the future_, isn't it?

Regardless, getting rid of Bash in a codebase of 1237 objects and 9752 kilobytes is another whole off-topic issue.
