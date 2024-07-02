From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Tue, 02 Jul 2024 12:18:47 +0000
Message-ID: <299624.rc1662414041@nixpkgs.nixlore.dev>
In-Reply-To: <299624.patch.06e9a5ed55a4@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.patch.06e9a5ed55a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1662414041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>    '';
>  
>    passthru.driverPath = "/lib/libfprint-2/tod-1";
> +  passthru.needsLibfprint_1_90 = true;  # https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

```suggestion
  passthru = {
    driverPath = "/lib/libfprint-2/tod-1";
    # https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484
    needsLibfprint_1_90 = true;
  };
```
same for the other 2
