From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix: add option to preface remote machines with a comment
Date: Thu, 16 Jan 2025 22:13:19 +0000
Message-ID: <374360.rc1919307666@nixpkgs.nixlore.dev>
In-Reply-To: <374360.patch.f5b304874d65@nixpkgs.nixlore.dev>
References: <374360@nixpkgs.nixlore.dev> <374360.patch.f5b304874d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374360#discussion_r1919307666
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
> @@ -1,209 +1,182 @@
> [...]
> -    mkMerge
> -    mkOption
> -    optional
> -    optionalString
> -    types
> -    versionAtLeast
> -    ;
> +    any concatMapStrings concatStringsSep filter getVersion mkIf mkMerge

are you sure that you did run `nixfmt-rfc-style`? https://github.com/NixOS/nixpkgs/blob/26594d3d1f45d6124ba8faee3572f0d358945c94/shell.nix#L34 but i assume that this is nixfmt-classic https://github.com/NixOS/nixpkgs/blob/26594d3d1f45d6124ba8faee3572f0d358945c94/pkgs/top-level/aliases.nix#L946
That formatting looks at least not [rfc-style'ish](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#inherit) to me
