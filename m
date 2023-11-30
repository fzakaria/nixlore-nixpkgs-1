From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srt: Add mingw32 build support
Date: Thu, 30 Nov 2023 03:15:25 +0000
Message-ID: <271031.rc1410107687@nixpkgs.nixlore.dev>
In-Reply-To: <271031.patch.cd467f92e5e2@nixpkgs.nixlore.dev>
References: <271031@nixpkgs.nixlore.dev> <271031.patch.cd467f92e5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271031#discussion_r1410107687
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/srt/default.nix b/pkgs/development/libraries/srt/default.nix
> @@ -14,7 +19,15 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ openssl ];
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
> +    windows.mingw_w64_pthreads
> +  ];
> +
> +  patches = lib.optionals stdenv.hostPlatform.isMinGW [

Can this patch be included unconditionally?

```suggestion
  patches = [
```
