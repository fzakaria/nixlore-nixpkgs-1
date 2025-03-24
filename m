From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 20:14:28 +0000
Message-ID: <392471.rc2010864079@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2009377572@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2009377572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010864079
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
> @@ -27,6 +27,12 @@ let
>      inherit buildVimPlugin;
>    };
>  
> +  nonGeneratedPlugins =
> +    self: super:
> +    lib.mapAttrs (name: _: callPackage (./non-generated + "/${name}") { }) (
> +      lib.filterAttrs (name: type: type == "directory") (builtins.readDir ./non-generated)
> +    );

Yeah, I think that's a literal more natural to read.
