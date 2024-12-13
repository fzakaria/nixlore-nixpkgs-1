From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: added versioning support + cleaned up
Date: Fri, 13 Dec 2024 19:32:30 +0000
Message-ID: <320052.rc1884404235@nixpkgs.nixlore.dev>
In-Reply-To: <320052.patch.5240d1f2e362@nixpkgs.nixlore.dev>
References: <320052@nixpkgs.nixlore.dev> <320052.patch.5240d1f2e362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320052#discussion_r1884404235
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18299,6 +18299,12 @@ with pkgs;
>  
>    apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
>  
> +  inav-configurator = callPackage ../applications/science/robotics/inav-configurator {

The package does not need to be moved outside pkgs/by-name - but you can still add it here for the new arguments:

```suggestion
  inav-configurator = callPackage ../by-name/in/inav-configurator/package.nix {
```
