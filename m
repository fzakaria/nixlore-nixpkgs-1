From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2021.8.0 -> 2021.11.0
Date: Thu, 04 Apr 2024 13:10:58 +0000
Message-ID: <301391.c2037177878@nixpkgs.nixlore.dev>
In-Reply-To: <301391@nixpkgs.nixlore.dev>
References: <301391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301391#issuecomment-2037177878
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Be careful not to bump `tbb_2021_8` from 2021.8.0 to 2021.11.0: https://github.com/NixOS/nixpkgs/blob/ae8f15ae441a54f9579c94186ab6d715fb9266c9/pkgs/top-level/all-packages.nix#L17093
> 
> Instead, try something like `tbb_2021_11: init at 2021.11.0`.

Thanks for the feedback. Is this what you had in mind?

```nix
  tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
  tbb_2021_8 = callPackage ../development/libraries/tbb/2021_8.nix { };
  tbb_2021_11 = callPackage ../development/libraries/tbb { };
  # many packages still fail with latest version
  tbb = tbb_2020_3;
```
