From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlock: 0.4.1 -> 0.5.0; sdbus-cpp_2: init at 2.0.0
Date: Tue, 22 Oct 2024 13:23:44 +0000
Message-ID: <350391.rc1810722856@nixpkgs.nixlore.dev>
In-Reply-To: <350391.patch.7b01b810a65d@nixpkgs.nixlore.dev>
References: <350391@nixpkgs.nixlore.dev> <350391.patch.7b01b810a65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350391#discussion_r1810722856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1906,7 +1906,8 @@ with pkgs;
>  
>    scarab = callPackage ../tools/games/scarab { };
>  
> -  sdbus-cpp = callPackage ../development/libraries/sdbus-cpp { };
> +  sdbus-cpp = (callPackage ../development/libraries/sdbus-cpp { }).sdbus-cpp;
> +  sdbus-cpp_2 = (callPackage ../development/libraries/sdbus-cpp { }).sdbus-cpp_2;

```suggestion
  inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
```
