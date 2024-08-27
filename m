From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Tue, 27 Aug 2024 17:42:39 +0000
Message-ID: <328634.rc1733288212@nixpkgs.nixlore.dev>
In-Reply-To: <328634.rc1717171744@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev> <328634.rc1717171744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#discussion_r1733288212
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
> @@ -26,4 +32,5 @@ let packages = self:
>      lib.makeExtensible (_: lib.mapAttrs (pname: data: self.mkNextcloudDerivation { inherit pname; inherit data; }) pkgs))
>      generatedJson;
>  
> -in (lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (selfNC: superNC: {})
> +# Create exentsible scope and merge additional thirdparty apps
> +in lib.recursiveUpdate ((lib.makeExtensible (_: (lib.makeScope newScope packages))).extend (selfNC: superNC: {})) (callPackage ./thirdparty.nix {})

Thanks this was helpful 👍
