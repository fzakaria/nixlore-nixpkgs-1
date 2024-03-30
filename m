From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 12:54:48 +0000
Message-ID: <300051.rc1545344144@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545268506@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545344144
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

Did you try to verify the result?
I am quite sure that running the vdhco binaries installer does not do what we should expect from it in the nixpkgs context.

I see that the following is happening

```
vdhcoapp> Writing /build/.mozilla/native-messaging-hosts/net.downloadhelper.coapp.json
vdhcoapp> Writing /build/.var/app/org.mozilla.firefox/.mozilla/native-messaging-hosts/net.downloadhelper.coapp.json
```

So it seems that its installing to `$HOME`, which is not valid in our context here as we are  running from a building user that has its `$HOME` set to `/build`.
We could install them system wide, but they are sadly also not valid in out context, so we might want to patch the file to write to `$out`. 
https://github.com/aclap-dev/vdhcoapp/blob/0b40d3e101c429fdae4e02ba1f593c2416b51eff/config.toml#L187 

Instead of patching we could also let it write to `$HOME` and move the manifest afterwards to some place, where it would be picked up by the `nativeMessagingHosts` option(s)  (hint: idk how that is done for chrome/chromium, but there is an [option](https://search.nixos.org/options?channel=unstable&show=programs.firefox.nativeMessagingHosts.packages&from=0&size=50&sort=relevance&type=packages&query=programs.firefox.nativeMessagingHosts.packages) for at least firefox in nixpkgs and there is also [one in home-manager](https://home-manager-options.extranix.com/?query=programs.firefox.nativeMessagingHosts&release=master), and it would be cool to support those for a good user experience) .

In addition it seems to have some installation detection (so for which browser it should install the manifests, as it's just installing Firefox for me), and i am not sure if that logic is valid in our context here. I would expect the derivation to have all *common* manifests avaiable (so chrome, chromium, firefox, ...), it we need to provide some way that its detecting in which browser context it is installed to generate the right manifest files.
