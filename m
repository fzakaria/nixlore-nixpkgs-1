From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk-flutter: add missing libayatana-appindicator patch
Date: Sun, 22 Sep 2024 23:53:01 +0000
Message-ID: <343742.rc1770662165@nixpkgs.nixlore.dev>
In-Reply-To: <343742.patch.165a6e50df6c@nixpkgs.nixlore.dev>
References: <343742@nixpkgs.nixlore.dev> <343742.patch.165a6e50df6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343742#discussion_r1770662165
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -162,6 +163,8 @@ flutter316.buildFlutterApplication rec {
>    patches = [ ./make-build-reproducible.patch ];
>  
>    postPatch = ''
> +    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"

In case the `outputs` of `libayatana-appindicator` get changed

```suggestion
      --replace-fail "libayatana-appindicator3.so.1" "${lib.getLib libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
```
