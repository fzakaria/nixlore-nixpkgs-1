From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:40:50 +0000
Message-ID: <326368.c2264218203@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2264218203
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![image](https://private-user-images.githubusercontent.com/5861043/354412384-cb2c3045-23f7-48d7-a599-0172c7fc8331.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjI1NTUyOTcsIm5iZiI6MTcyMjU1NDk5NywicGF0aCI6Ii81ODYxMDQzLzM1NDQxMjM4NC1jYjJjMzA0NS0yM2Y3LTQ4ZDctYTU5OS0wMTcyYzdmYzgzMzEucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI0MDgwMSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNDA4MDFUMjMyOTU3WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9YTc1MDRlZjUxYWQwYTA2MTM0ZDI3OWQ5YWVkYTQwMGM1Zjk0N2MwNDRkNTM3OGFmNTIxNWQxY2U1NzQ3OGQxNiZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.gOdxEoWV4UN8x-EsdyEB9vxGjOOJ__14Z36_hNJVL8s)
> 
> Is this package building for you?

No, not after the 6 of July (if I recall correctly) I think it was, it seems to be a problem with a unit test which are triggered, I have an `overriteAttrs` which disables `nativeCheckInputs` so that the build will work.
```nix
python-zbar_p = pkgs.python312Packages.python-zbar.overrideAttrs (oldAttrs: rec {
  nativeCheckInputs = [ ];
});
```
I have not figured out yet which unittest there needs to be disabled for the build to work, but `cobang` works on my PC.
It was something I wanted to look into it more after this merge request (made it before I learned that the `python-zbar` package broke) and try to make a pull request with a fix and maybe become a maintainer of that package too, since it does not have one currently
