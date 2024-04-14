From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sun, 14 Apr 2024 17:56:43 +0000
Message-ID: <300051.rc1564844821@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545268506@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564844821
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p $out/opt/vdhcoapp
> +
> +    cp -r . "$out/opt/vdhcoapp"
> +
> +    makeWrapper ${nodejs}/bin/node $out/bin/vdhcoapp \
> +      --add-flags $out/opt/vdhcoapp/src/main.js
> +    runHook postInstall
> +  '';

I already referenced nix ways of adding using the manifest when provided by the package in my prior comment https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545344144 

> Instead of patching we could also let it write to $HOME and move the manifest afterwards to some place, where it would be picked up by the nativeMessagingHosts option(s) (hint: idk how that is done for chrome/chromium, but there is an [option](https://search.nixos.org/options?channel=unstable&show=programs.firefox.nativeMessagingHosts.packages&from=0&size=50&sort=relevance&type=packages&query=programs.firefox.nativeMessagingHosts.packages) for at least firefox in nixpkgs and there is also [one in home-manager](https://home-manager-options.extranix.com/?query=programs.firefox.nativeMessagingHosts&release=master), and it would be cool to support those for a good user experience) .

which contains links to the firefox versions.
in [my config](https://github.com/Shawn8901/nix-configuration/blob/7f752168f303fc5de4b0d528f95862bcd7f95092/modules/home-manager/private/desktop.nix#L160) i am using the HM version 

For chrome/ium i am not aware of builtins for generically adding packages, tho there is a starting point in adding them hardcoded, not usable for us right now here, but maybe someone else will pick that up at some day
 https://github.com/NixOS/nixpkgs/blob/efb96bc312fdd1fc4fdca67b4901f1a3409b7bda/nixos/modules/programs/chromium.nix#L127

and i guess it would be fantastic if we could already place the manifests for chrome
