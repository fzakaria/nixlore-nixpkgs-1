From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Wed, 18 Jun 2025 08:57:27 +0000
Message-ID: <402480.rc2154052988@nixpkgs.nixlore.dev>
In-Reply-To: <402480.rc2152529416@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.rc2152529416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2154052988
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6109,7 +6109,6 @@ with pkgs;
>  
>    tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
>    tbb_2021_11 = callPackage ../development/libraries/tbb { };
> -  tbb_2022_0 = callPackage ../development/libraries/tbb/2022_0.nix { };

Alright, then let's move all of them to pkgs by-name, instead of using a deprecated way so we have green on all checks.

I have created the following:
https://github.com/NixOS/nixpkgs/pull/402508
https://github.com/NixOS/nixpkgs/pull/417775

At the same time, I will have to ask the following:
>So I think the best thing to do here is to keep the default.nix here as-is, then add 2021_13.nix under the tbb/ dir as a new version. Then add a new top-level alias for it in the same spot that I link to.
Then either in a separate commit or PR we can update all existing packages that reference tbb_2021_11 to use tbb_2021_13, and if there is breakage found, at least those dependent packages can roll back to _11

If tbb is so sensitive and has had problems in the past with version updates, instead of keeping two versions or more for the packages that don't like the lastest one, wouldn't it be better for those packages to do something like this in the buildInputs?
```nix
(tbb_2021.overrideAttrs (oldAttrs: {
  version = "2021.11.0";
  src = fetchFromGitHub {
    owner = "oneapi-src";
    repo = "oneTBB";
    tag = "v2021.11.0";
    hash = "sha256-zGZHMtAUVzBKFbCshpepm3ce3tW6wQ+F30kYYXAQ/TE=";
  };
}))
```
and like that they can keep it locked to a specific working version as long as they want and until updating that version works.
