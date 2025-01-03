From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Fri, 03 Jan 2025 04:23:40 +0000
Message-ID: <368138.rc1901456338@nixpkgs.nixlore.dev>
In-Reply-To: <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev> <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#discussion_r1901456338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -1,34 +1,116 @@
> [...]
> -    substituteInPlace $out/share/applications/rquickshare.desktop \
> -      --replace-fail 'Exec=rquickshare' 'Exec=rquickshare %u'
> -    cp -r ${appimageContents}/usr/share/icons $out/share
> +
> +  # from https://github.com/NixOS/nixpkgs/blob/04e40bca2a68d7ca85f1c47f00598abb062a8b12/pkgs/by-name/ca/cargo-tauri/test-app.nix#L23-L26
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"

```suggestion
      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
```
