From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Mon, 01 Apr 2024 16:12:05 +0000
Message-ID: <300051.rc1546520654@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545268506@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1546520654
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

you can not write to $HOME of *your* user when building a package derivation, which comes from a build server
I mean we are adding it to nixpkgs, so that it gets shipped by nixos binary cache etc arent we? :slightly_smiling_face: 
But luckly there is a nixos option, which will pick up system wide installed manifests.

`programs.firefox.nativeMessagingHosts.packages`  will look for messaging hosts put at `$out/lib/mozilla/native-messaging-hosts/` of the given packages, via the firefox [wrapper](https://github.com/NixOS/nixpkgs/blob/4c147d4246aa82bd105bd805a6209e4a5071dd32/pkgs/applications/networking/browsers/firefox/wrapper.nix#L38).  

The home manager option i have linked in previous posts will link that to $HOME, when given [in](https://github.com/nix-community/home-manager/blob/820be197ccf3adaad9a8856ef255c13b6cc561a6/modules/programs/firefox.nix#L27) `$out/lib/mozilla/native-messaging-hosts/`
