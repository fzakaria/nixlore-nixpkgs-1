From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix x86_64-darwin build
Date: Sun, 04 Feb 2024 16:46:39 +0000
Message-ID: <283514.rc1477367742@nixpkgs.nixlore.dev>
In-Reply-To: <283514.patch.1ac1e38a17f6@nixpkgs.nixlore.dev>
References: <283514@nixpkgs.nixlore.dev> <283514.patch.1ac1e38a17f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283514#discussion_r1477367742
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Without this OpenSSL from nixpkgs is not detected
>      ./darwin-non-static-openssl.patch
> -  ] ++ lib.optionals (stdenv.isDarwin && !(darwin.apple_sdk.frameworks ? UserNotifications)) [
> +  ] ++ lib.optionals (stdenv.isDarwin && isNull UserNotifications) [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
