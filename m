From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Tue, 05 Nov 2024 14:39:37 +0000
Message-ID: <332242.rc1829473357@nixpkgs.nixlore.dev>
In-Reply-To: <332242.patch.b72471ad1126@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev> <332242.patch.b72471ad1126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#discussion_r1829473357
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firedragon/default.nix b/pkgs/applications/networking/browsers/firedragon/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      "--enable-jxl"
> +      "--enable-private-components"
> +      "--enable-proxy-bypass-protection"
> +      "--with-app-name=${pname}"
> +      "--with-app-basename=${applicationName}"
> +      "--with-distribution-id=org.garudalinux"
> +      "--with-unsigned-addon-scopes=app,system"
> +    ];

The following are already handled in `buildMozillaMach`:
- `debug` is already handled by the `debugBuild` flag, which is `false` by default
- `crashreporter` is already handled by the `crashreporterSupport` option;
- `necko-wifi` is handled by `geolocationSupport` which is false when `privacySupport` is true;
- `tests` and `updater` are currently always disabled in `buildMozillaMach`
- `distribution-id` get set to `org.nixos` in `buildMozillaMach` and should stay like that even in forks of Firefox, as it identifies to the users that this build was distributed through nixpkgs.

```suggestion
    extraConfigureFlags = [
      "--disable-debug-js-modules"
      "--disable-debug-symbols"
      "--disable-default-browser-agent"
      "--disable-gpsd"
      "--disable-rust-tests"
      "--disable-warnings-as-errors"
      "--disable-webspeech"
      "--enable-bundled-fonts"
      "--enable-jxl"
      "--enable-private-components"
      "--enable-proxy-bypass-protection"
      "--with-app-name=${pname}"
      "--with-app-basename=${applicationName}"
      "--with-unsigned-addon-scopes=app,system"
    ];
```
