From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: move configure flags to a separate variable
Date: Sat, 20 Jul 2024 23:57:05 +0000
Message-ID: <317109.rc1685553746@nixpkgs.nixlore.dev>
In-Reply-To: <317109.patch.7c2fa5702400@nixpkgs.nixlore.dev>
References: <317109@nixpkgs.nixlore.dev> <317109.patch.7c2fa5702400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317109#discussion_r1685553746
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -37,12 +37,37 @@ let
> [...]
> +  crossConfigureFlags =
> +    let
> +      platform = stdenv.hostPlatform;
> +      inherit (platform) gcc isAarch32;
> +    in
> +    [
> +      "--cross-compiling"
> +      "--dest-cpu=${let platform = stdenv.hostPlatform; in

```suggestion
      "--dest-cpu=${
```
