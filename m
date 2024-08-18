From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Sun, 18 Aug 2024 14:25:13 +0000
Message-ID: <335607.rc1720989291@nixpkgs.nixlore.dev>
In-Reply-To: <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev> <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#discussion_r1720989291
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beidconnect/package.nix b/pkgs/by-name/be/beidconnect/package.nix
> @@ -43,13 +31,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      install -d \
> -      $out/native-messaging-hosts/chromium/ \
> -      $out/native-messaging-hosts/mozilla/ \
> +      $out/etc/chromium/native-messaging-hosts \
> +      $out/etc/opt/chrome/native-messaging-hosts/ \
> +      $out/etc/opt/edge/native-messaging-hosts/ \
> +      $out/usr/lib/mozilla/native-messaging-hosts \
> +      $out/usr/lib64/mozilla/native-messaging-hosts

```suggestion
      $out/lib/mozilla/native-messaging-hosts
```

We don’t use `usr` or `lib64`. Other than that this looks good to me, thank you for packaging this!
