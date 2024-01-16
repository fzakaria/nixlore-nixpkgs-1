From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Tue, 16 Jan 2024 12:47:41 +0000
Message-ID: <281320.rc1453381205@nixpkgs.nixlore.dev>
In-Reply-To: <281320.r1823254597@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.r1823254597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1453381205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dpp/default.nix b/pkgs/development/libraries/dpp/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  PKG_CONFIG_PATH = [
> +    "${openssl.dev}/lib/pkgconfig"
> +    "${libsodium.dev}/lib/pkgconfig"
> +    "${libopus.dev}/lib/pkgconfig"
> +  ];
> +
> +  cmakeFlags = [

```suggestion
  cmakeFlags = let
    libExt = stdenv.hostPlatform.extensions.sharedLibrary;
  in [
```
