From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Wed, 25 Oct 2023 14:40:59 +0000
Message-ID: <263351.rc1371887712@nixpkgs.nixlore.dev>
In-Reply-To: <263351.r1697557204@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev> <263351.r1697557204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#discussion_r1371887712
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ohxproto/default.nix b/pkgs/data/fonts/ohxproto/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchzip
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "0xproto";
> +  version = "1.300";
> +  underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
> +
> +  src = fetchzip {

Let's put this inside a let block of the source, just to make sure no one confuses it for an actual argument of `mkDerivation`.

```suggestion
  src = let
    underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
  in fetchzip {
```
