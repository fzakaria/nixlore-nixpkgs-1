From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd_2_4: fix cross compilation
Date: Sun, 25 Aug 2024 10:19:39 +0000
Message-ID: <337084.rc1730302339@nixpkgs.nixlore.dev>
In-Reply-To: <337084.patch.d2b1a6d0120f@nixpkgs.nixlore.dev>
References: <337084@nixpkgs.nixlore.dev> <337084.patch.d2b1a6d0120f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337084#discussion_r1730302339
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -70,6 +80,10 @@ stdenv.mkDerivation rec {
>  
>      (lib.enableFeature luaSupport "lua")
>      (lib.withFeatureAs luaSupport "lua" lua5)
> +  ] ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [

```suggestion
  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```
