From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix: add option to preface remote machines with a comment
Date: Thu, 16 Jan 2025 23:46:01 +0000
Message-ID: <374360.rc1919375791@nixpkgs.nixlore.dev>
In-Reply-To: <374360.rc1919307666@nixpkgs.nixlore.dev>
References: <374360@nixpkgs.nixlore.dev> <374360.rc1919307666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374360#discussion_r1919375791
X-GitHub-Login: bryanhonof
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

Looks like I did...
