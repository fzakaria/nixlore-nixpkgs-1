From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Mon, 01 Apr 2024 11:41:16 +0000
Message-ID: <300051.rc1546241784@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545268506@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1546241784
X-GitHub-Login: HannesGitH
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


> Instead of patching we could also let it write to `$HOME` and move the manifest afterwards to some place, where it would be picked up by the `nativeMessagingHosts` option(s) (hint: idk how that is done for chrome/chromium, but there is an [option](https://search.nixos.org/options?channel=unstable&show=programs.firefox.nativeMessagingHosts.packages&from=0&size=50&sort=relevance&type=packages&query=programs.firefox.nativeMessagingHosts.packages) for at least firefox in nixpkgs and there is also [one in home-manager](https://home-manager-options.extranix.com/?query=programs.firefox.nativeMessagingHosts&release=master), and it would be cool to support those for a good user experience) .

might be kind of a newbee question, but is there a way i could write to those options via my derivation or is the user supposed to do something in the lines of 
```nix
programs.firefox.nativeMassagingHosts = [ "${pkgs.vdhcoapp}/host"]
```
(provided i/this derivation moved the manifest there)
