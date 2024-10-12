From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] dotnet: pin bootstrap SDKs used in stage0 source builds
Date: Sat, 12 Oct 2024 11:11:32 +0000
Message-ID: <348077.patch.343895ba3705@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077/commits/343895ba3705f3bf405ff47f0be70e145cbd5958
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/8/bootstrap-sdk.nix      | 293 ++++++++++++++++++
 .../compilers/dotnet/8/default.nix            |   3 +-
 .../compilers/dotnet/9/bootstrap-sdk.nix      | 249 +++++++++++++++
 .../compilers/dotnet/9/default.nix            |   2 +-
 pkgs/development/compilers/dotnet/9/deps.nix  |  16 +-
 .../compilers/dotnet/9/release-info.json      |   4 +-
 pkgs/development/compilers/dotnet/default.nix |  26 +-
 pkgs/development/compilers/dotnet/dotnet.nix  |  25 +-
 pkgs/development/compilers/dotnet/update.nix  |  57 +++-
 pkgs/development/compilers/dotnet/update.sh   | 239 ++++++++------
 pkgs/development/compilers/dotnet/vmr.nix     |  10 +
 11 files changed, 784 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix
 create mode 100644 pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix

diff --git a/pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix
new file mode 100644
index 000000000000..d375888acc1b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/8/bootstrap-sdk.nix
@@ -0,0 +1,293 @@
+{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
+
+# v8.0 (active)
+
+let
+  commonPackages = [
+    (fetchNupkg { pname = "Microsoft.AspNetCore.App.Ref"; version = "8.0.7"; hash = "sha256-4jkbKvnRim+1K1KMDzHzzjZk9ALU2lYJVY1Fzr8Cmqs="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-+gSph/v+GCUhUlyb9yBy7v+sWvZhcjn9PhAKP1xm0xc="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.App.Ref"; version = "8.0.7"; hash = "sha256-q35Ye0w5YqX12JOMXeAXp7ce4nvZQlv0K4GN6hSCz5g="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-Zhucf6Bi73PwwJZBYal8LFsbPe3aaWTf/g7f12su6pg="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-aKi/gbcUkHHqqQbJvVjD6rZJe1YoBpVKcPaG8p/RJVU="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-mGymtgCLHafeYFTA82T6Ruj9MsbTJi+oiQlntwCS1xc="; })
+    (fetchNupkg { pname = "Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-NavF+UDtMhTRiO1LeN+4UvOrr4cmJDrdvi0C+uCB85M="; })
+    (fetchNupkg { pname = "Microsoft.NET.ILLink.Tasks"; version = "8.0.7"; hash = "sha256-f5lV1hSHDoP+mzLEtRndiepCDRSQCc9BMkoZ10FO27g="; })
+  ];
+
+  hostPackages = {
+    linux-arm = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-arm"; version = "8.0.7"; hash = "sha256-kfJiiNrix0/dfkKyW/Fo6SRUcZRE2ufaJe/7u+gMGuY="; })
+    ];
+    linux-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64"; version = "8.0.7"; hash = "sha256-qT4qs7VGoiD8STLc+9/Oweasqhuzjo5o0479owprdo4="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-SywZF6WpanKLjK/Agd2fg15jiJyg6ipEMOGIk3ov8rw="; })
+    ];
+    linux-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-x64"; version = "8.0.7"; hash = "sha256-AmO3HSbELrEOkylAYu/8guY4RAFTGybyqB9o6Qggu+A="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-FHDfZkRYJvCoZmShUjFaPntkS4ekKjYqM2G6Om3QmwM="; })
+    ];
+    linux-musl-arm = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm"; version = "8.0.7"; hash = "sha256-57qig8jhQTyHa54iGsIiWli8sf2lqc75UAVKEu1eIIM="; })
+    ];
+    linux-musl-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64"; version = "8.0.7"; hash = "sha256-ze1/X4CPUGJSjKXxZH/SQpm7BWjWcJARxqqWH70wEhM="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-xm+eRqJAjcR03YyN0CkXBx8/PeQriUcBp1PmjpzPigo="; })
+    ];
+    linux-musl-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64"; version = "8.0.7"; hash = "sha256-fN/p3EsF88XH+lH/JwM9YjEnl67WfreGdGBkhcRVwF0="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-J1hXKVo/2+s6EAaRCeAOfpy+mY/uHj5+1J8jkmg43tc="; })
+    ];
+    osx-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64"; version = "8.0.7"; hash = "sha256-AptvL7jkaOXNo82UfCHw2pyu2oT1RaQyPTnqErLzBng="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-TfM8MOsT1f5Yzvru21SZfSmWr9U7RkJQH4qwOw0FyY8="; })
+    ];
+    osx-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.osx-x64"; version = "8.0.7"; hash = "sha256-xmaCkREdoHrVOPuFgRe02lavelIXy8EejP1Mzbqar4k="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-/SKPvKib4tlfGmReovNBcNnbOCH5tI+2XjK63f/64CI="; })
+    ];
+    win-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.win-arm64"; version = "8.0.7"; hash = "sha256-mRCD5NP3wtweY3bycRN771EHoeanG5HkIygdo7T7hcs="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-PdexwXWs0Bu7PNkkXV0zKD+fb4oum77qawDiIo1ZLOA="; })
+    ];
+    win-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.win-x64"; version = "8.0.7"; hash = "sha256-U28dIRDuxiccu+dA1mahXzIpHcvabObyqhQBDic1pCs="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler"; version = "8.0.7"; hash = "sha256-iykLWHnmHRc5UKiyk4Ymi3beFIxJ7v6OeNokD8weFes="; })
+    ];
+    win-x86 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.win-x86"; version = "8.0.7"; hash = "sha256-DUfqCuw0mLD3wzroAoA9BC35Qv0LZ38edS0hWWm4pSI="; })
+    ];
+  };
+
+  targetPackages = {
+    linux-arm = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-arm"; version = "8.0.7"; hash = "sha256-94dHSlIjmexH7YFJwpypKV1/agrv9fMB9ViFimH25fI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-arm"; version = "8.0.7"; hash = "sha256-1U15/HnPzA90/SQkN8xtddR+HKmPKPft4dU9P/0t1Ys="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-arm"; version = "8.0.7"; hash = "sha256-17jGHzqhTkEkT7vGv3J1QLMa0IIFTL7ZozEjxSAc8fI="; })
+      (fetchNupkg { pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-SAWxq7EZzBRHqlGhCMS0YwkxeVDVEMdCPJOeV7bWsik="; })
+      (fetchNupkg { pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-ee7glotC63mP5WUg3HbAFipuHc4JSZJeta0/Jx18hnU="; })
+      (fetchNupkg { pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-APvp47y8fDE1uFucTyZ8pql82aom/Yb9OhHqCHTHv2I="; })
+      (fetchNupkg { pname = "runtime.linux-arm.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-VS1bTjLs+PgL1AuZG/OjGXs+D5x2q+yGbtAKZ5RYPUw="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm"; version = "8.0.7"; hash = "sha256-qJGjpAKvtRb9pxPGwVhTQsyPTk4Kfl9Z56keDVF2H/Q="; })
+    ];
+    linux-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64"; version = "8.0.7"; hash = "sha256-YiBHc3PC2qms/39IvJkaLfe/Eug9W97bz78XKKkqax8="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-arm64"; version = "8.0.7"; hash = "sha256-ffTw2G+T5Jk7v57tx3C2DWOXbD0lCu4IJf7v61hNnu8="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-arm64"; version = "8.0.7"; hash = "sha256-cQfBGSoZfnuBu+G5dWWxdxy8MzChoIpxWDvkkN98Z8M="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-E5NTiS8SKxeTPxZVx4HJeQAhgT+to9k2lfOqZNDSIKI="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-5pPn41+CwhZIo+U9zi5IIl0LwTAqKX/pfXgCKQpF2v8="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-JSeRTYEWm38cTV+zy0J418CdTtIaryMYgUAQO9LWbx8="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-WJOilD+MFQEY3YGFXK3gmg4INk50qjAd9pC6Aadi/B8="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.linux-arm64"; version = "8.0.7"; hash = "sha256-/IaiIJAxfwGDYbcrTjHqNh+lfwr1ImNIadtWw8StN08="; })
+    ];
+    linux-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-x64"; version = "8.0.7"; hash = "sha256-s6pb37BjE7TMBO2lQexUoJ+m+uhPB3unTR/BGYG+mVI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-x64"; version = "8.0.7"; hash = "sha256-Hi/PhR7YDn7kKLcOGymy90BX+a9jOTmheLetKlOuhW0="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-x64"; version = "8.0.7"; hash = "sha256-c3ekBpJZOS/2JD5KkktVQRVesPxTJmzpm05ROVR0mxo="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-i7qpife+v7/1ymKa26jQ2Udm+BAxWAl26fRqEPZeQxg="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-XrNp0SM44cS9P3FO6Eg7QSceNVvvfiz7Z9vxH36XGbc="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-aYx6Zx2rvP0eyHD1HRnIOOQ3Gb/sA44cu6j6hZ4402c="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-PNYNnT/0YKW6l3evbMT5SzFpfRPDJjqhKpK2WUJhLtg="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.linux-x64"; version = "8.0.7"; hash = "sha256-PHVtlzkrkjEp0edQiFC3o2G7SoK0Tcu4qNsWvBX88ns="; })
+    ];
+    linux-musl-arm = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm"; version = "8.0.7"; hash = "sha256-9ADbCAMxEgsGPlBjuBHxWivAmAXZN2hr2SgIXOXw85k="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-musl-arm"; version = "8.0.7"; hash = "sha256-RzPUST5VXIAlMoLUSmwJCEvH2Pp3lnCdQBaj6ijrv5M="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm"; version = "8.0.7"; hash = "sha256-HS8emZ5XWdTVrYPOe5K7vx9RURl3MLZaiutOtAVqzF8="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-GMh+zDKmRap+DrWJQve4j2cnz2D/8yNxsHnc4fd8FC8="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-+boHBCjSgI1IPg8GsdueK6a/GEMY2La5dnY3z13W4xQ="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-exodwmW4mMb+T9wpJ4oPZUbMZaPNQi9GYGgMLJ8VQps="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-yr0T47Ix38a9RgVDAfHgJlw9CKcm8Vdjtp9DUZ93yYY="; })
+    ];
+    linux-musl-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64"; version = "8.0.7"; hash = "sha256-kjyhOmqXN2rBQx+oE9TIgkokfBJLxc6WeuGNE23IH2Y="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-musl-arm64"; version = "8.0.7"; hash = "sha256-M9AZVRoq+jh3sd1Ojwlj/Geglr+40RvxYg2y/T4+Z1I="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64"; version = "8.0.7"; hash = "sha256-2Ne+4YGJhhzLiEZ1B3LdpQH71D95PA3bqTE+xr4YTgU="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-20Y9yKvsRs/ohbXg06Rrv+EkrFBMo/PZaOqG53x66yc="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-/hksfydKOPm+K9qYevmHsd0YVTCXuJwAa6Cm8Ps3UpQ="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-nsOwWRhkKitNQ9X3799YiatvvyEIHv20q0QeqcI5LmY="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-TEzSFRcVzomarLxc0vmSy9LaTwQTcZouyxalA6cSySQ="; })
+    ];
+    linux-musl-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64"; version = "8.0.7"; hash = "sha256-lq0qJfRz4tMeVfePWE4q2S7RXDTgu6k+wtAlarSTEdo="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-musl-x64"; version = "8.0.7"; hash = "sha256-ZgMM4TjYHPGRfo8zJdaEOunQDeNR+sRPP8tK1W7vm84="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64"; version = "8.0.7"; hash = "sha256-Ks2GywNlXigjO3agtL15VvXWFx0RYRvKxQUiCToZbeE="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-iIT65nO8Wszkw1HZLlurThevrr1DqRAESVVt2DllkJE="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-HLnS2tfcCYzb0rsjEPKiw91SPV9iD5Mfn9L0FyXqLfM="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-AoiK9Ii99ppr5cmGhar70CrYWgvPI3uu2SbFmyzux5I="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-/UOgY9NYf+KmUKgPaalfMJA903nHdyJRu4VvuVDsrtM="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.linux-musl-x64"; version = "8.0.7"; hash = "sha256-cgqYyfVXJyn5EcKnEF1404N9LNw3c2cCYfOmyz+YyUs="; })
+    ];
+    osx-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64"; version = "8.0.7"; hash = "sha256-zMBpSXV8dlGI/3ZB9Lx4qQnAHFNCwsjuEAuQzxHWDJU="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.osx-arm64"; version = "8.0.7"; hash = "sha256-cNQHG7xlOgB6o3u0h2+n6uA4M8abci2YbYXwYaXnnbs="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.osx-arm64"; version = "8.0.7"; hash = "sha256-RNzRuZH5j1socRsKmzxRLDdQZ/V9FRrT7jdbxtbOSI8="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-FpKoX8FjwCRqoeqfawbC5F7gu5/QTisfXM9dWgFQBaI="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-l/cu8tR1x9HLrQho+QNpGUvFMHPV5vCmnq0JyNoP+cs="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-0FDa4DaDV/2HZjT44MeKKlaQAMJkHtodCoFfXsRh/6s="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-eMzHQs6kNKyj0qn4i5xJscZTyX9E4AxbGpgmkgCb9wI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.osx-arm64"; version = "8.0.7"; hash = "sha256-ee+hxp9EGI2A9Tode3zO8Z0f5Vji1YZemKxWlG8mlos="; })
+    ];
+    osx-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.osx-x64"; version = "8.0.7"; hash = "sha256-TWXhiLxVkTem4aoBfWpVEhbWvfECfqJQqFP4X8BMhCY="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.osx-x64"; version = "8.0.7"; hash = "sha256-jlJIQtWuE/CqRuwCam4ucYq1OROQzicouDeM3brpNTI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.osx-x64"; version = "8.0.7"; hash = "sha256-SN4fTW9O3m2uHQf0B15UXT5Cdxf23SJ03rQ4ye6FR4Y="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-sEJVew2/aDe0zkXvq8PHhlgVaj+eY22OELepWxT8D1g="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-pRwdbcPA1ci70X1HlTnHS/LjISzk2wghf83WHsfGgzg="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-POM7B7N97NBpPgYxkdv9J47YQ9kruVtxqybTsUv7EHM="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-MmKfRBlW3MPFuGjMBnJP2vavSFMKG4MTpNiUog/ZVhg="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.osx-x64"; version = "8.0.7"; hash = "sha256-OV6KxOTGpYAhgLA7euaB2QYD++DvpjioOGmZHeR6c3w="; })
+    ];
+    win-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.win-arm64"; version = "8.0.7"; hash = "sha256-gAhk5LDRxVIJIbh82oHOuJmyez6U9wxeFLOGQjupGLo="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.win-arm64"; version = "8.0.7"; hash = "sha256-h3YTgrncy1VeAm6Rp2bF6Ht/rgmIt1SjqKjZ37KUKrg="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.win-arm64"; version = "8.0.7"; hash = "sha256-X8uywecvgEye7lOfZH7fO9UBSZYWtbAx3Wz23cGUi+0="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-xnkbL6gPKXfBSuLczbQUeGt2NjxSggXFbyW6Ry47sqY="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-8bqkX7JyNR8xGs4tr904msRAzMl0bkxWk1RATlGVCUQ="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-CUo/aDpFMmvikIQzk8Gz6KljPaVlEBYlTmvsmoYfyWU="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-IfUDna/s53i8lR9VGd2itAhyvdrQchN88+miOejI0hY="; })
+    ];
+    win-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.win-x64"; version = "8.0.7"; hash = "sha256-QQy6f/lh/b0qzP25Yp4M3zOchq7dQeJazVcUHWhpYgE="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.win-x64"; version = "8.0.7"; hash = "sha256-QgO8fe5enNYneTnpxBFPVvYt6DdfIo9YE81olZBgTwo="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.win-x64"; version = "8.0.7"; hash = "sha256-T2cZ1C1FCj1vhADB7fGm6H7q0BlB4mDnvF+qAnaeU1c="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-tDcmJoa2grbScwuj28igMEK0C7XAPVhDnVKV+Vm+mXU="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-jG780cisD85cXdmwwrqYaBI9F2lc4ILrodc1Kj9wgWA="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-8vXCDGvIvd77yGVEapGZZ9jiLPj7dmk9KsVhspHzIHU="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-gwKKGjRakQtE8jvQb1pkRqxAPpc41ZYhjASeF/H02WU="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.win-x64"; version = "8.0.7"; hash = "sha256-COqr5vND6W08rXarNfUH7NMiiU8Y78nf+xRcCACz3Ls="; })
+    ];
+    win-x86 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.win-x86"; version = "8.0.7"; hash = "sha256-b9/de+HVcacDwBWzQCOxVo39ZhjbRMvPfw735cXlWHI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.win-x86"; version = "8.0.7"; hash = "sha256-RlhUACR4s1jWG9sb3gbbhoyhnnmPz2KennKWBF9F59k="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.win-x86"; version = "8.0.7"; hash = "sha256-n03qkdmKOQg/Jm5cN8PnK0NMcZaHdmy7noIWRL7CYnw="; })
+      (fetchNupkg { pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost"; version = "8.0.7"; hash = "sha256-lTwIKMi0DN4z7mzQ0AEmr5BDS1r7W4m7Ey0Kco4RTio="; })
+      (fetchNupkg { pname = "runtime.win-x86.Microsoft.NETCore.DotNetHost"; version = "8.0.7"; hash = "sha256-AuXy8RVI4MJv4njBUcQ+V4vqDnexlO44LMJ986AMVlQ="; })
+      (fetchNupkg { pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostPolicy"; version = "8.0.7"; hash = "sha256-1Gl5ETx6ozeNPbqbegOg+6j/Ey84mnqktM8ylvL+FzI="; })
+      (fetchNupkg { pname = "runtime.win-x86.Microsoft.NETCore.DotNetHostResolver"; version = "8.0.7"; hash = "sha256-n+82uz/gjgFNNF/2LYmzyQH8DZeRxzkEGqKg8r3jbUU="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.Mono.win-x86"; version = "8.0.7"; hash = "sha256-WMhPcFEwSxoasMc24nd9PQis7h7Po9q/wY5h0sEfPpc="; })
+    ];
+  };
+
+in rec {
+  release_8_0 = "8.0.7";
+
+  aspnetcore_8_0 = buildAspNetCore {
+    version = "8.0.7";
+    srcs = {
+      linux-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/d37fc703-70c6-46f2-a5a1-b60f45fd71d0/6a74aa0bb89feb7f795df1ea92d030bf/aspnetcore-runtime-8.0.7-linux-arm.tar.gz";
+        hash = "sha512-0BB0QSI6RPHE2foIwtZrGHXSCRf7Hayrf4CkLw2hQoVw3Ry4a8H25O7zQU4XcHaPyPF7g20Perm4kISLwYzosA==";
+      };
+      linux-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/421d499f-85cb-43dd-97b2-8ebfd06dda8a/61b03be4662125e4af044c7881e66f0e/aspnetcore-runtime-8.0.7-linux-arm64.tar.gz";
+        hash = "sha512-Xx0xsO/Hk2Vav0KJ+PHH6M0f+r/WWzhbSeP1IyJ3xizPu9rSpRcxqKiFlKBsLJd044hlyz9+GcmSWhKyW0C0hQ==";
+      };
+      linux-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/06cbb934-ef54-4627-8848-a24a879f2130/52d4247944cee754ec8f4fd617d502a6/aspnetcore-runtime-8.0.7-linux-x64.tar.gz";
+        hash = "sha512-x0edwAj853wr/Koawcn+b2Tvfllgn/9nB9oUl1qt5z48siuX8rOSKiZC+o2EOjyvcUqzorNXq+2khrnQ+L67GA==";
+      };
+      linux-musl-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/a3898e56-a160-4817-b6a2-712c5cb64266/1a465710acd917f8002548f426deebd0/aspnetcore-runtime-8.0.7-linux-musl-arm.tar.gz";
+        hash = "sha512-msyLyMX95pLe+Fsd/6qGSPzGoqSCwlKIJmDs3EyotL6NWSdIkb+5sQbMpihJpwW0gu9bTFOQFOKE3CMJI0/+Ig==";
+      };
+      linux-musl-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/d7c07119-b207-4ded-b41f-2f3fca16099b/4463b6690425cf7faa37519dfbe89a46/aspnetcore-runtime-8.0.7-linux-musl-arm64.tar.gz";
+        hash = "sha512-yluNn72+PDj1YNZicFvgAXSIX8er2HWsBWyXeIQQMpr5AX7GBSoUa5QU0m/5VqzN/cbvMVqvfGk2sFIKkyBJPw==";
+      };
+      linux-musl-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/7fb2c473-d403-4347-83c8-243b9840d7f1/2aeb8220ea65ee119627f6145102599e/aspnetcore-runtime-8.0.7-linux-musl-x64.tar.gz";
+        hash = "sha512-pg1HDe4aHaNM5NnoSm3KHn3yu7yLOw/ONlQ/cSuKPaeKPd9ZtKwjGYb0mm+0T1micKGE+rvaag4JjQGNPir6Rg==";
+      };
+      osx-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/f8909467-b187-4651-86ab-6edbbc21f6e8/f07e4a0141b3907f83079c0dd44188ca/aspnetcore-runtime-8.0.7-osx-arm64.tar.gz";
+        hash = "sha512-8C47Ok7DZqK+fvWW9yiRT7fDgQ7VB+vK3iewn/YufLhM1LJMhDjK2nK5nmD8dHfYaKbLVwg6OTh/eQCHT6o19w==";
+      };
+      osx-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/e2410d8b-380c-400f-ae85-c0451afc35e1/cf601795432ee94bf55f03f8fef08e6d/aspnetcore-runtime-8.0.7-osx-x64.tar.gz";
+        hash = "sha512-hndlJQxasEMQI9Wbn9BKwKyGh5fi6htCV+RNkwM9ZT5I2Hdrt+fLvewJSlpgAC0oM8WlgJT+VMK2QCsc4ogsSQ==";
+      };
+    };
+  };
+
+  runtime_8_0 = buildNetRuntime {
+    version = "8.0.7";
+    srcs = {
+      linux-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/1dc20d39-a5c4-4e23-a70b-842fcd6d603a/814d37d9c67811d9d2837905e4330eab/dotnet-runtime-8.0.7-linux-arm.tar.gz";
+        hash = "sha512-zP6VqVvjxk1WjG953zkdr3MwT6LCrt9GFs2Zge/hHKxpjBV9g3XaOv2mkbeBJMxmcv3nNTsP6k1F2hXgAwQKKg==";
+      };
+      linux-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/710337b9-9cb6-4bc8-8d13-daeab2578a08/b3ec8c17f85e340820a0ab36a3870168/dotnet-runtime-8.0.7-linux-arm64.tar.gz";
+        hash = "sha512-meaVmhFW1avI8Mc7PUk/weEKQtSKVzIm68+9+Wu2+xyHAdtbNYKkMDziak94TnTrQCy25eS827Xfq4/qIhz+Ag==";
+      };
+      linux-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/cf3418ca-0e14-4b76-b615-ac2f2497f8ec/2583028ea52460cb1534d929dc7970fe/dotnet-runtime-8.0.7-linux-x64.tar.gz";
+        hash = "sha512-iOmsNK1ax27sVJny640ao1B2UYyEKFTsEFOVPTSWnHvxxbLbziRdus46GMO4pMedLvLS/xBc6dF8u9voE9ixbw==";
+      };
+      linux-musl-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/2bb39900-40fb-4a9b-8c6c-17a46d2022ca/8fa92b782e35d1799e987487b06da37e/dotnet-runtime-8.0.7-linux-musl-arm.tar.gz";
+        hash = "sha512-A67LNIqZ0K/JuQAG4UoMde1p9+9suGifrBce3w+Iqqkoo5XOQzo5DO4cpCVVYFEcidjYJ6V1shh24uf5TVvO7w==";
+      };
+      linux-musl-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/131bbb56-05f0-42f5-bcd0-7f34519c3987/88bfa5e29ea09629c1e62857402cd466/dotnet-runtime-8.0.7-linux-musl-arm64.tar.gz";
+        hash = "sha512-JJJGCCSY0/a1o6A0dSesWpjs0P3iNda7SLsY5LsDHtpoM1JgNSeemel/u13Fj7oTLJvtXzNELEflcakfZI+oYw==";
+      };
+      linux-musl-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/938cbaf9-8ed5-44c4-bbb3-fa982add0482/29c59ec494a4349190c29b2d03d8957b/dotnet-runtime-8.0.7-linux-musl-x64.tar.gz";
+        hash = "sha512-MThqOvbL7qPhsOLxCdECIsWtQQV1QP1cYmlZ7H0qVCuFnJaZy4ahrIEut/7ROdyrDFPsuK32eP4K0Exiz2wfjQ==";
+      };
+      osx-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/ccacebeb-3dda-4887-9a98-e2dc9a9d9dc2/0ecac27f49c0111f4877cac54ff873a0/dotnet-runtime-8.0.7-osx-arm64.tar.gz";
+        hash = "sha512-ivZVVzNQ9r4LRyI65ycsqNSfs8dPb8Fn5ySSZ8FhaELuoJcJIFoHrNO4alrIYgJu0Saezl5oHD/VCtqDUcXf3A==";
+      };
+      osx-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/c0e3a3f4-d235-4531-a1f2-1ff969cac1ab/837430d708532d74b7296108a681b9bb/dotnet-runtime-8.0.7-osx-x64.tar.gz";
+        hash = "sha512-CRB94ExnSPs9mNciluNHCm01UaZr/MMQ0r4PZ43Ry4yxOohrG34eOFbhLAdmzVAH+ZImJWU6bihPWrj8gO4ErQ==";
+      };
+    };
+  };
+
+  sdk_8_0_1xx = buildNetSdk {
+    version = "8.0.107";
+    srcs = {
+      linux-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/020bb759-11a7-49be-89f1-b2935c8fea05/c2df282e9aeabab835159e8a368b04da/dotnet-sdk-8.0.107-linux-arm.tar.gz";
+        hash = "sha512-eCBltL+WkByRRIQSuyL7onlY6IEsq6CgLPjb8jM/cyC6LB7svvSFn0A064DQS9uFOhg24dKEvfX2I8dBbfyYYQ==";
+      };
+      linux-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/8d60cad9-ce0f-43de-8dd3-fa3fd39fae11/ce3bd2ec1177f519b45fe30c6e9bb74a/dotnet-sdk-8.0.107-linux-arm64.tar.gz";
+        hash = "sha512-q0h4c4J2d/RO/kNy4MMlpI8zkAjQAweHbh5WeVvABr4XcOix+VgccZfqG/hX6uUlrKGJNFkfYDNj+P6eAh57Kg==";
+      };
+      linux-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/7280c125-4555-41e5-8060-cd69e4e325a4/34e25b09d2c92b71215f8974a4eeded3/dotnet-sdk-8.0.107-linux-x64.tar.gz";
+        hash = "sha512-EOD73FieXg3k+w/g6cg5uyJXxRlIA3oiTUNYuDKLZ5EBSrTLFkvrYXyDUxpu13Sss3sI5KG1PxZePrhT/UGpWQ==";
+      };
+      linux-musl-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/17620b9e-7cbc-44b5-ad52-7b93845b5480/277f76f99f6e33d6ca273c5647c5e61e/dotnet-sdk-8.0.107-linux-musl-arm.tar.gz";
+        hash = "sha512-5uYyXGKSv0NaB3HDPq8zDcEyoRNy6m0SQn9abCTLbbJg2Vsd+7o8Iyz51RZvYRkqBcfjvkIQoFpmh2NPsKiHxg==";
+      };
+      linux-musl-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/119a72b4-47c5-4c7d-afb1-1116f25bf03b/39b9016420f86e19dec95a08d8a7c4c9/dotnet-sdk-8.0.107-linux-musl-arm64.tar.gz";
+        hash = "sha512-W5mgdgfK5lLks5LBenhW/7Xfk56V10HQfDhdQi5VETlFZ7UQIhPaHcZRg2gNDpCNg8Q8lbFL+r7DBcp3MdnWdg==";
+      };
+      linux-musl-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/10822ebb-400d-4ebc-80eb-f81fefb5b126/f18a8a171534bc6c28dde71bf1dbe8a2/dotnet-sdk-8.0.107-linux-musl-x64.tar.gz";
+        hash = "sha512-8lyV+az/TbFlk1Qf2lF8Mkd+thjcmtWzmDpKtb1i/dPAPH2fVq/hEyr/UTe73EFh4Lg/fIEByxdmuC7UByvs7w==";
+      };
+      osx-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/2bb0f88b-19ab-48f3-b0ff-146629c3ead8/8e59918475c54fe4d881ce8f5bbde2bc/dotnet-sdk-8.0.107-osx-arm64.tar.gz";
+        hash = "sha512-spP448rSAnjuheMLSxuqYVwwsOerpVex0CSNnlxFV+Mjtyav3eA4bAIn1svG+VyO9Uk+IJy1pCtk6Mf25JUiTg==";
+      };
+      osx-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/c26fc34d-c784-4c4a-a2b1-43bf3599d4e6/c3ebead0223edb028c7e53eecf37048e/dotnet-sdk-8.0.107-osx-x64.tar.gz";
+        hash = "sha512-m8YlFSIPkkyt8C5b6ID6gTttCwz4whmafpMOJegVdv8+iIlOWgtpHYsKHjL+GrRJn/R9gM0ATwevYdbTYu+2VA==";
+      };
+    };
+    inherit commonPackages hostPackages targetPackages;
+  };
+
+  sdk = sdk_8_0;
+
+
+  sdk_8_0 = sdk_8_0_1xx;
+}
diff --git a/pkgs/development/compilers/dotnet/8/default.nix b/pkgs/development/compilers/dotnet/8/default.nix
index 8b98aa962dc9..d7310cd81994 100644
--- a/pkgs/development/compilers/dotnet/8/default.nix
+++ b/pkgs/development/compilers/dotnet/8/default.nix
@@ -1,9 +1,8 @@
 { callPackage
 , dotnetCorePackages
-, bootstrapSdk
 }: callPackage ../dotnet.nix {
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
+  bootstrapSdkFile = ./bootstrap-sdk.nix;
   depsFile = ./deps.nix;
-  inherit bootstrapSdk;
 }
diff --git a/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix
new file mode 100644
index 000000000000..7aedb19f0d54
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix
@@ -0,0 +1,249 @@
+{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
+
+# v9.0 (go-live)
+
+let
+  commonPackages = [
+    (fetchNupkg { pname = "Microsoft.AspNetCore.App.Ref"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-nXyDJnmj+FbK0lKLdWuMWx0cOao1dPBjsnUMurlHiO4="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-dunJ5oMAES7sbGOgBTIzcfyRPCM/eCvWaGtDLuKeaVU="; })
+    (fetchNupkg { pname = "Microsoft.NETCore.App.Ref"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-rYbxWdZoJyEe/BVbHf7hlpBodNK2bdH9MLCD1XT7v68="; })
+    (fetchNupkg { pname = "Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-reb9N2kvknlTCMk/xhWXY+LaqGhlOw3j8rL6ExedNAQ="; })
+    (fetchNupkg { pname = "Microsoft.NET.ILLink.Tasks"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-bN63ja7pcNbBc0Zs0EvI2itTdmnzwaXfetfyq5KiJtE="; })
+  ];
+
+  hostPackages = {
+    linux-arm = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-arm"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-sojgmVrF8AoSXezqDvSXJ9zTjxLKHCaGqe+nLJ+ES9E="; })
+    ];
+    linux-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-PKzsi1/nT/2Taj1IBmVR1NlpZeUHn4KZ0q6ewr9uTEY="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-EiEgsIaUT5dcUVtUyKGo+DBuJO/blQx8aA6Ar0xVMaQ="; })
+    ];
+    linux-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-0gj0GNivUatxVYMTvj0kChqif6UPrNkqIiqLIOCkIZQ="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-Eude2kSbeQjqM6mkpZF03owmmNfEoavmDpS+Oao3xF0="; })
+    ];
+    linux-musl-arm = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-YniLNH1/mDrn9nEoXbipW0UWT89UITykNbiS5NZ8F2o="; })
+    ];
+    linux-musl-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-iF2Iv4nrfnuOjClhh8C1UfX1kd67DBQZthDhDj3PqLc="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-kmsB6RYsUytkjiZqyUT/6lVelRYzw9DWfr2zoWRol5w="; })
+    ];
+    linux-musl-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.linux-musl-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-YETL82auvOBXN3HvvA+FXu5slvcUWtcC44wz0kAJ0zI="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-d41zVk+3b0XskHZ3cBAJK8NFpTJ+Ru95pnjIrQStTFw="; })
+    ];
+    osx-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.osx-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-Rxn4civ7GnjlO/op6+5T7xsOcSAIyF1MHGCOwq7/e54="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-CCRTWNVpmtOL4xQqOAOzMqtNZhCyvZkKJlDloof0HMY="; })
+    ];
+    osx-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.osx-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-5oaDm7xt9qkkURIeBY3elDfsNkWtJG33rXx0pIJRP2Y="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-AhQrn6dfKenZ8uykuV1DDdN8hggI9Nd/LCKeh83+2Ko="; })
+    ];
+    win-arm64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.win-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-j9co1m1izGysd9VljBm9lo7zW29/qBA2Qj0MYaYcI0c="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-GvlxGdc6f+jTLS60CF1dvhb5K6ES4aRygR4NvaK/vVA="; })
+    ];
+    win-x64 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.win-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-HPJHlpeSsMlNaCcs4pN6hHROwLmaK5F5QbZ4lsKZtpY="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.DotNet.ILCompiler"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-NBylyIg6SFrKYcHchaTaujGb/nxOv+RIg+7Iwg5k3l8="; })
+    ];
+    win-x86 = [
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Crossgen2.win-x86"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-1hqCBjD2xSl8mUF5V37Cmr4WpH9ryhALylDBLT+E/ZU="; })
+    ];
+  };
+
+  targetPackages = {
+    linux-arm = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-arm"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-3je0rdpHOW1l/iF3ecF2/ftCyitfxyBibyywLiusJ8s="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-arm"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-hgv7CLltndroZv5k084+v1AR6xDZnvlF6Q7ku1vVias="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-arm"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-I/t/MihCgrJW5peMDogIKoSNrx7bYqyrZSfLoXUtugg="; })
+      (fetchNupkg { pname = "runtime.linux-arm.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-o1abcKcVJBU57FXA/zea28b2cVhXqH/RHWTFdpU2SDs="; })
+    ];
+    linux-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-WZIgsr+3v1hdYCi+E+lHHntfof/o7QXwIa0H5gubTZk="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-hfur5LH1dDeZSse/xqjRWiQenN1Sfv6aPZNrXvydw0I="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-ZLj35nJcPS5yn33XMaLnz7yVBJjqApB3wS6quzzW+bw="; })
+      (fetchNupkg { pname = "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-gPd1AHhEoT/HNqQ90qNnjdrM/oUy8VcmGYWO5Zfpj2I="; })
+    ];
+    linux-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-x64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-KFCWI0mgi3hrYyzPYxb6D468twJyllZP5CW/a/K0gJ4="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-pNOydMIo6ZNpGtKiPcgi+LJy0DY45tcUWZCOx9r6jU4="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-9hSOIcpmB1Wz+q26WMxk/ZwDMXYBjkXCs/XXMTaec8A="; })
+      (fetchNupkg { pname = "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-dTIDcM0fAkQ3zRBI60nNuW/3qVhkWuXjquTAFagYGtM="; })
+    ];
+    linux-musl-arm = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-VFigL+0Ysg5aQWd/6Qk5XchxhPxJfQaaLo047LYdKEg="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-musl-arm"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-w7U30BMWSzdjDk1FJcltlZXnsWQsug4SchahuvyHNxo="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-P7c+nwja+URC7eZe848sz/QzpqN7Zhxjy2fnjnmeQjM="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-hlVdFrVWWx6ECL8hVIt+WeKPiI/0CNbiVYD/5U700rU="; })
+    ];
+    linux-musl-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-arm64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-OiMrdhGj32XWc0VKTDHwq58AD3eeiII8tthKip1yFPc="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-musl-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-spQ7sZKWMYPPlYUmKCGzFApJOWHFhCpeegZm04G9JWY="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-musl-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-hspM9qZ4sNRATz81xFIYj5dLlpCBkyxaKZVcOIPwqqI="; })
+      (fetchNupkg { pname = "runtime.linux-musl-arm64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-1kzyTWsWaGU5qUYY0kzQDKl6RVZ9XDsm8MxFNU+HmGU="; })
+    ];
+    linux-musl-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.linux-musl-x64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-Ma5XdeyoBQ4d62HBkHWjWACTUDp/S9MtBAsutCCihFc="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.linux-musl-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-lk/JodZ+XomAohSgyKM2k8eRu0s73dgMp4mgTlh5fM8="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.linux-musl-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-mw1QXmFUQHnQmCFtvRWltE2WSb6VPXVYUWg7vsLH2FY="; })
+      (fetchNupkg { pname = "runtime.linux-musl-x64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-81AvJlA7OSA0CHofH6r46OK1QtS5aVEyR/tPN6pixP4="; })
+    ];
+    osx-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-2zx5mJdep5fWIi0iZKOonEUILgDBNeR40lPRCStkPIY="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.osx-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-g3G3cK0S1iXroK9EASdots1loagbwGbBrtfb3xO5nyw="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.osx-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-3VMYzG9L0pbjfQsQJDIiYDjAx79UsxPnuyZakWrM7Vc="; })
+      (fetchNupkg { pname = "runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-2NUa4VTb/X1iLy4ydDOmIrGSmlIXE0w9AoPE64WE0N8="; })
+    ];
+    osx-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.osx-x64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-FKGblSVPmqwSmUZ4uPOWv+9v1rJgqpYLS46SqaAsNoQ="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.osx-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-CCsfmrfGEvIWP5qykjBcEhtTz1UiWHBhbNrG223g+8I="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.osx-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-kwZA5tH0ZVig32AnK5QW8ELz49nvzWCoIjU56/mOrU4="; })
+      (fetchNupkg { pname = "runtime.osx-x64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-N5BenFs+Ma0eXUyIwyqbY/RJq2xdeUjgV41vhpVbAqo="; })
+    ];
+    win-arm64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.win-arm64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-kbFA50EsPoHnrSrZscBZzTZzogO84Pa3zhaTXDPuqa4="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.win-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-dYyGgqNsRMBwSW+xzlqd31Mbz1E5WM6/tiX9GQXvpis="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.win-arm64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-+sNtiZOev4p81WVRTUPzX7xBuip14jNyDWB/xzJMov8="; })
+      (fetchNupkg { pname = "runtime.win-arm64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-pW15+u6YxQS0+qV+SdZQqs+E12B/X+v11QdLTt9rc0Q="; })
+    ];
+    win-x64 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.win-x64"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-N63cL3IfO9q36Wr4O10seCS/w9scr5FjHH6bCPhSdj8="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.win-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-xU7RvUsBY55eEBy7d+H19lUg2hVPm77fGll8qmh57yo="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.win-x64"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-fqQxVj5r39s/Lsky5yQDTGYwcDCRs7O0rPvMCVGcqLI="; })
+      (fetchNupkg { pname = "runtime.win-x64.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-G9VZ4CImoeFnqQMW6K2Mx6Wt2AQaUpBv2wOhwWvbyqs="; })
+    ];
+    win-x86 = [
+      (fetchNupkg { pname = "Microsoft.AspNetCore.App.Runtime.win-x86"; version = "9.0.0-preview.7.24406.2"; hash = "sha256-08SVeyF0xfKxMaNg9Tk58ITv3j3WVeggkbISCe2RHuI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Host.win-x86"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-6kiZFJjo8w+84y1jyibEOVHWa9o3kNiG+n89xQzA1GI="; })
+      (fetchNupkg { pname = "Microsoft.NETCore.App.Runtime.win-x86"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-H9q25USVrirBzQmaMHZ55AHeet1kArQkm5qVMnRvYgs="; })
+      (fetchNupkg { pname = "runtime.win-x86.Microsoft.NETCore.DotNetAppHost"; version = "9.0.0-preview.7.24405.7"; hash = "sha256-gHcP0Y3iDDIQRgB7e7pfUOG/NBFO4IIaWN6jzoJYQw0="; })
+    ];
+  };
+
+in rec {
+  release_9_0 = "9.0.0-preview.7";
+
+  aspnetcore_9_0 = buildAspNetCore {
+    version = "9.0.0-preview.7.24406.2";
+    srcs = {
+      linux-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/5e16d860-eacd-48cb-9d3b-a29894cf74fc/f1e9a698798f7325b1e28588c7075cfb/aspnetcore-runtime-9.0.0-preview.7.24406.2-linux-arm.tar.gz";
+        hash = "sha512-xaYPwkz9nMsnwCKTipNmijRPHz8b20HgH0dAu3mK0ENBtbMP1K7xKdk2yQmthHPPYHKnb5mexiYiHflpbHPcxQ==";
+      };
+      linux-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/28370706-3338-4dd5-9992-6cd1d86ba666/354c9434538f587c3198fe57fa0d2e00/aspnetcore-runtime-9.0.0-preview.7.24406.2-linux-arm64.tar.gz";
+        hash = "sha512-cGkl/eW7k7mONHVA/gmDzggZosolIO0tW/xFFctoUlh6MPKYUrUSUJtmDa+O52/zyLstL9eOR8auFW5vAM3pGA==";
+      };
+      linux-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/bdb8a419-432c-4f1c-b5ad-ae6e27617b5c/65b26a64e3dda62c456a7a45df73dc1e/aspnetcore-runtime-9.0.0-preview.7.24406.2-linux-x64.tar.gz";
+        hash = "sha512-RPhsQHtQGnAKrq4s6Vz1RNhcCLQc3RLO4iv8/dA8T2oW5JXZ+DFfXlama35hh6T8OdiZ+WemX3OIPkAXI0MnXA==";
+      };
+      linux-musl-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/058d32bd-03e3-4867-8c62-79e88b5b9b69/784891ca110016d0afa902cc4176e46f/aspnetcore-runtime-9.0.0-preview.7.24406.2-linux-musl-arm.tar.gz";
+        hash = "sha512-CLZ8o0Ei8GM3DQ8kYGF0Am0+Z/h2esLkxDk8IU5gjUfYLa0XepfF5uKNCJQSQD91ASwAzaq7EJ5GHiZq1qYgxQ==";
+      };
+      linux-musl-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/94ac38de-a00b-45a1-a37a-c7b4d8a52ddf/135aa93213a5f87c7feaf267e305a3b3/aspnetcore-runtime-9.0.0-preview.7.24406.2-linux-musl-arm64.tar.gz";
+        hash = "sha512-3xVgbijmgWJznWtfOjhSZky9jXj/jo6+0H4veMhpnQ3UvSo8O1yYtjv9rhEGcg/UBp00nQ1OMgN97qd6Tpfv7Q==";
+      };
+      linux-musl-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/60441f64-edc5-4c33-8022-107be30d728b/a3375f19b72b8e23d5394e3a1e2a1806/aspnetcore-runtime-9.0.0-preview.7.24406.2-linux-musl-x64.tar.gz";
+        hash = "sha512-vdtmYj4m05HUWHtG9re+UoB4jrA1XFWARAFsGhIGIAXyYnvT/fUcsnH4XqqR+5IFMu8jXt12TkymOTFZXh+1Kw==";
+      };
+      osx-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/b2836c76-8c1d-4030-b7f6-0cd5ec1b640b/ea922caf251b0245b96ba2afd7ebb2b4/aspnetcore-runtime-9.0.0-preview.7.24406.2-osx-arm64.tar.gz";
+        hash = "sha512-ggCvVZx29b8S9eBJXChag32+KcesLWxWJUD3B3qmj6ZdwFIFtLIZ5y941Vwgp1pRT2zPP1PW7PNP0s6ggXp+3g==";
+      };
+      osx-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/d0813855-fdde-47df-8d71-119af034e409/40989f36db96de19bc682d62cbadd8e3/aspnetcore-runtime-9.0.0-preview.7.24406.2-osx-x64.tar.gz";
+        hash = "sha512-DzCda4SczsjhOBLen/cPrFzHh4W3HzVvxj5QcCljBXZokqPf10uum0d17ERJM10D0EZJSkFjBPVuW6d0bzMWyg==";
+      };
+    };
+  };
+
+  runtime_9_0 = buildNetRuntime {
+    version = "9.0.0-preview.7.24405.7";
+    srcs = {
+      linux-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/074a9718-7e48-46ad-99c2-1de78504111f/23e4f1e407d3c7f019156e633a59f753/dotnet-runtime-9.0.0-preview.7.24405.7-linux-arm.tar.gz";
+        hash = "sha512-a/QNToN/dPCsks5QTBh7M+4da6ZT3ugAa7r1pvkj7v+6LLnC+TggeFbIS7nkHVw/QtCgsd1iu9mZfohb6rajrw==";
+      };
+      linux-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/248e66b8-594d-4738-8b01-2aa045faf3fd/686e989ba0365848fb4f81f8d780812c/dotnet-runtime-9.0.0-preview.7.24405.7-linux-arm64.tar.gz";
+        hash = "sha512-90QLZ5MVxtNbEtg5oc9SyWF4TVZST1Lpang0u9p79OW/1yYIEUjPcfsZsxB8ex85aBovrn6H8dn6BjS3Ckf0sg==";
+      };
+      linux-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/41a47c9d-c08b-4abe-a2d1-920b51fe16b0/f6af3aa0615cc1625bfc77cd38e16d02/dotnet-runtime-9.0.0-preview.7.24405.7-linux-x64.tar.gz";
+        hash = "sha512-nt5GvC5vh6n1kviIVipM3ab/oBypgi9tSuWGp8R40+T+bHB1ik6ey7qGRFl4xo+AXR1tb003/GU6K3UQMJ3V3A==";
+      };
+      linux-musl-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/4c4efbb5-befb-41fd-aab2-7b1a0d0b4921/69e5daec0c5b967f7f27abbc49343c06/dotnet-runtime-9.0.0-preview.7.24405.7-linux-musl-arm.tar.gz";
+        hash = "sha512-1idQfTbg7j6KYlPQSIuyyFRYuhJAFrMsikgew9YD9Dk7cA8c0IxWQKrRlxVGUmiY/7BJ6VkMvWVd2kN1t9d1fg==";
+      };
+      linux-musl-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/d680fd8e-6530-4da3-85d9-9c76c56cc737/c4d4b30f592e8a374f86c7f261886207/dotnet-runtime-9.0.0-preview.7.24405.7-linux-musl-arm64.tar.gz";
+        hash = "sha512-V7sQnSvWbG4nO1TUu7SDalM3XxyxO+0ROca8lQ+F3ndAcAFP0Z3bi0NYj6MvbeYIEbQ8v/XSmx9TfLggZWH8XA==";
+      };
+      linux-musl-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/0c5ee877-7142-41e4-bca9-244fa4fa129f/46a54128a24c0a2c75ca2d4e8aca5f28/dotnet-runtime-9.0.0-preview.7.24405.7-linux-musl-x64.tar.gz";
+        hash = "sha512-ND2RGJT/O2HPbuVgtaXaFKi4Tp3/oiEVKdiF6BMUprDoi2AYs6EW8FsLzW6AsqHoy0VUfxk6SaOq/N85krWA5w==";
+      };
+      osx-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/a71e7742-36b6-4f68-a573-b3437fc53a77/571d8fff000e17abd5d820cafc600b63/dotnet-runtime-9.0.0-preview.7.24405.7-osx-arm64.tar.gz";
+        hash = "sha512-redTA+OcM69tfqEDabuH1dRGYZ0v+mMNseg0KxV37+aDHY8yMW+w4FNuVuCtt5eMTht13e+aLRzahle4/EVzVg==";
+      };
+      osx-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/dc29a044-d48d-43cd-a56c-2b8cba456df2/888138574a36ee8c2fe1af2e33c1119d/dotnet-runtime-9.0.0-preview.7.24405.7-osx-x64.tar.gz";
+        hash = "sha512-FzUnRtG3gCcnZsbqIL2wlh+ABLr8Uph3ZE+lNrwOdEHrSNZc0FxOuQFySWUTYcdz2JsewcFyC9T84P6WVhTUig==";
+      };
+    };
+  };
+
+  sdk_9_0_1xx = buildNetSdk {
+    version = "9.0.100-preview.7.24407.12";
+    srcs = {
+      linux-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/d684965c-26a1-4ad9-964e-eba707075cb2/a76775d98eb7565314c7061881ebda5e/dotnet-sdk-9.0.100-preview.7.24407.12-linux-arm.tar.gz";
+        hash = "sha512-uXw1fPii4SmyInSOI7WTQ8QmS23J2+AMWgG/LT9Xwaa8YeXsBTt1zg0XQ0l34WFtPvt8RkKsoY2Ltf57bA+QbQ==";
+      };
+      linux-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/9dce0bb1-16ab-4670-9af4-57b6bd1c0c21/ba6055b1ad714158742dd1b2373adaed/dotnet-sdk-9.0.100-preview.7.24407.12-linux-arm64.tar.gz";
+        hash = "sha512-yK4IhYyczxbXtIebcgHqIr1Z6X8ZJNT/KyUHkWjJBtiKKGTmeWJEtn22EqNhcJaf7yEoeao7IjJBh5XH5+bVJg==";
+      };
+      linux-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/84a39cad-2147-4a3e-b8fd-ec6fca0f80dd/d86fc06f750e758770f5a2237e01f5c5/dotnet-sdk-9.0.100-preview.7.24407.12-linux-x64.tar.gz";
+        hash = "sha512-O8G924vrv6niVkh4ccOYTr4sm8d7ZE3SXkZg8Sx2BC9QCTETWggKl/JlvExVBEMxUL3go8oZw/etcSeDUHb8jg==";
+      };
+      linux-musl-arm = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/ad7426e9-3acf-402b-a2d4-de7046d67137/8c596827e70ab0960dad22502e17d7fc/dotnet-sdk-9.0.100-preview.7.24407.12-linux-musl-arm.tar.gz";
+        hash = "sha512-zSfP1WSDxR9I0SwgTj3gvUkLCB0q3Q09ufGukFzvdHBhNye+tSE8bmip2s0sRsyrjkvys361qOoZpdMER8QpGA==";
+      };
+      linux-musl-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/dbf65449-bd68-4127-b39e-0a63b7807d01/107d0ef2ea0f771da9922f9bde0f04c4/dotnet-sdk-9.0.100-preview.7.24407.12-linux-musl-arm64.tar.gz";
+        hash = "sha512-HMtritbi0y89J7I0eDzeAeJeXDGcqMX5AyDh6iz08qPMWIQanXgcOmPYoDtFg5HdRaFsltIKDE+A5XDW3s2A+Q==";
+      };
+      linux-musl-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/0499097c-376a-4e66-b011-fe4996c96795/c3e842772e3edaedfd3410467b789519/dotnet-sdk-9.0.100-preview.7.24407.12-linux-musl-x64.tar.gz";
+        hash = "sha512-9VjU0+iuQwzlRKgVcZf5CEhJmY+HiOJrmiD3QnYawasJwSQj4NHu0dO+16JXiLcX41JVhrEJd/m+xBSudqw1FQ==";
+      };
+      osx-arm64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/49e6076a-438d-44de-a34d-6ad47af02423/f20bca6b909e3bd42679c14c8288fd0f/dotnet-sdk-9.0.100-preview.7.24407.12-osx-arm64.tar.gz";
+        hash = "sha512-Cvd//rJ+RLLmlcqr+oUlT5THeAe+bZb8ar3aHXG+JmhXMgxdwC1d+WjaiWOlLNKupLTK1t/GVArSa3tTK/g/2Q==";
+      };
+      osx-x64 = {
+        url = "https://download.visualstudio.microsoft.com/download/pr/4a7fc24d-481e-4202-8654-06cf5fba0ebd/a4084481acd9aa803ad1ebf3cd668646/dotnet-sdk-9.0.100-preview.7.24407.12-osx-x64.tar.gz";
+        hash = "sha512-tBCmXWn5kepVyB5ffqWMmM7vMJ1j3dIadomEikpFFs24mPjjZwKlVKUfwiQgz7/+emYqeFF1u8Hr4cM/z2/7+A==";
+      };
+    };
+    inherit commonPackages hostPackages targetPackages;
+  };
+
+  sdk = sdk_9_0;
+
+
+  sdk_9_0 = sdk_9_0_1xx;
+}
diff --git a/pkgs/development/compilers/dotnet/9/default.nix b/pkgs/development/compilers/dotnet/9/default.nix
index 2c7c83aaa6be..55cb65f49503 100644
--- a/pkgs/development/compilers/dotnet/9/default.nix
+++ b/pkgs/development/compilers/dotnet/9/default.nix
@@ -3,7 +3,7 @@
 }: callPackage ../dotnet.nix {
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
+  bootstrapSdkFile = ./bootstrap-sdk.nix;
   allowPrerelease = true;
   depsFile = ./deps.nix;
-  bootstrapSdk = dotnetCorePackages.sdk_9_0;
 }
diff --git a/pkgs/development/compilers/dotnet/9/deps.nix b/pkgs/development/compilers/dotnet/9/deps.nix
index 0f037dae7be9..265cc719b6a8 100644
--- a/pkgs/development/compilers/dotnet/9/deps.nix
+++ b/pkgs/development/compilers/dotnet/9/deps.nix
@@ -1,10 +1,10 @@
 { fetchNuGet }: [
-  (fetchNuGet { pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm"; sha256 = "a0c6f109957b1aef641201cc95da7637b3ed15d945c75edcd978e77a5054976e"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/9.0.0-rc.1.24431.7/runtime.linux-arm64.microsoft.netcore.ilasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm"; sha256 = "96e02f1574f73caaa06f44bb0b7083e4dfcdc90f98d81e9dc94a7d1167b5b6ee"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/9.0.0-rc.1.24431.7/runtime.linux-arm64.microsoft.netcore.ildasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { hash = "sha256-Cnf16Gdf6i0o9RHafH3ADxAe9rYI1BF7X7shte+gNYo="; pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/9.0.0-rc.1.24431.7/runtime.linux-x64.microsoft.netcore.ilasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { hash = "sha256-fAmxww6qryPdO4OztPXaG17wqdmMYV6I7jQgnKMbZSE="; pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/9.0.0-rc.1.24431.7/runtime.linux-x64.microsoft.netcore.ildasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm"; sha256 = "13fcc80223606a4b26ba78a8b82e2f2c730fc1cdc74883de0bb7a866057efcd0"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/9.0.0-rc.1.24431.7/runtime.osx-arm64.microsoft.netcore.ilasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm"; sha256 = "5506ee2b8732e36941e3265236540346ac67e0d4597c036f347835e58379ce6f"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/9.0.0-rc.1.24431.7/runtime.osx-arm64.microsoft.netcore.ildasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm"; sha256 = "3b6cdb847784016e0d2269ee2a578b7f8de2df0eea4f31f379d74aa459d7a7cd"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/9.0.0-rc.1.24431.7/runtime.osx-x64.microsoft.netcore.ilasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
-  (fetchNuGet { pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm"; sha256 = "131879f89cc784e3cbad29b8b8358da314c8ee95747dedc2683e389ba0d422a1"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/9.0.0-rc.1.24431.7/runtime.osx-x64.microsoft.netcore.ildasm.9.0.0-rc.1.24431.7.nupkg"; version = "9.0.0-rc.1.24431.7"; })
+  (fetchNuGet { pname = "runtime.linux-arm64.Microsoft.NETCore.ILAsm"; sha256 = "79a3d3ae88cd91e78a458b48b2a01d09ec3220cfaa9ea564a03ffa7f75e24839"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ilasm/9.0.0-preview.7.24405.7/runtime.linux-arm64.microsoft.netcore.ilasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { pname = "runtime.linux-arm64.Microsoft.NETCore.ILDAsm"; sha256 = "17aeebdcd182c63b8ffe6096d018840a64a5f5024da6459001d09da27d35d275"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-arm64.microsoft.netcore.ildasm/9.0.0-preview.7.24405.7/runtime.linux-arm64.microsoft.netcore.ildasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { hash = "sha256-OQng91EywuVFrtqiC+0CmBYW1Q1FVS9YfXxC6FCgK3c="; pname = "runtime.linux-x64.Microsoft.NETCore.ILAsm"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ilasm/9.0.0-preview.7.24405.7/runtime.linux-x64.microsoft.netcore.ilasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { hash = "sha256-3l/8Dox+7rPkB6Gq5ayffEkVluiPXTDY1NRgvPFY9os="; pname = "runtime.linux-x64.Microsoft.NETCore.ILDAsm"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.linux-x64.microsoft.netcore.ildasm/9.0.0-preview.7.24405.7/runtime.linux-x64.microsoft.netcore.ildasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { pname = "runtime.osx-arm64.Microsoft.NETCore.ILAsm"; sha256 = "459428f3d72d429b85ab78ef187a2c5be38ab3def3c28c7aa4ffd8ecebbcba91"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ilasm/9.0.0-preview.7.24405.7/runtime.osx-arm64.microsoft.netcore.ilasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { pname = "runtime.osx-arm64.Microsoft.NETCore.ILDAsm"; sha256 = "ffe12d235a84a45bc745e98e1ed73609dda5ac649dd6788ccfa38e8bcfe05b8b"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-arm64.microsoft.netcore.ildasm/9.0.0-preview.7.24405.7/runtime.osx-arm64.microsoft.netcore.ildasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { pname = "runtime.osx-x64.Microsoft.NETCore.ILAsm"; sha256 = "ec0cfb19ba2c605e026db2a2f2727910c59b88e57bb22958556c084ca591f28a"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ilasm/9.0.0-preview.7.24405.7/runtime.osx-x64.microsoft.netcore.ilasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
+  (fetchNuGet { pname = "runtime.osx-x64.Microsoft.NETCore.ILDAsm"; sha256 = "63561d9624177c6ad61f58de8209e816e0dda2497a67dd6f2feff1a20a0f8f81"; url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/runtime.osx-x64.microsoft.netcore.ildasm/9.0.0-preview.7.24405.7/runtime.osx-x64.microsoft.netcore.ildasm.9.0.0-preview.7.24405.7.nupkg"; version = "9.0.0-preview.7.24405.7"; })
 ]
diff --git a/pkgs/development/compilers/dotnet/9/release-info.json b/pkgs/development/compilers/dotnet/9/release-info.json
index 89a33e292fae..deecb8e777f3 100644
--- a/pkgs/development/compilers/dotnet/9/release-info.json
+++ b/pkgs/development/compilers/dotnet/9/release-info.json
@@ -1,5 +1,5 @@
 {
   "tarballHash": "sha256-t4BQcN1rCG5XKfsJJqnpBHzyXtCrWbQaxpJ8gBpRrVk=",
-  "artifactsUrl": "https://dotnetcli.azureedge.net/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.9.0.100-rc.1.24452.1.centos.9-x64.tar.gz",
-  "artifactsHash": "sha256-HRu23+7cJVAoTaFm0hnHk1lOC8HiBIvTs9TgWKVS8xw="
+  "artifactsUrl": "https://dotnetcli.azureedge.net/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.9.0.100-preview.7.24407.1.centos.9-x64.tar.gz",
+  "artifactsHash": "sha256-HYnmUZfDUM3AKXXRX4DEHd0t+CUuqcqXBNgSqPM7noM="
 }
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 69cd17ec6244..88aaa28c8d2d 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -23,18 +23,20 @@ makeScopeWithSplicing' {
       fetchNupkg = callPackage ../../../build-support/dotnet/fetch-nupkg { };
 
       buildDotnet = attrs: callPackage (import ./build-dotnet.nix attrs) { };
-      buildAttrs = {
-        inherit fetchNupkg;
-        buildAspNetCore = attrs: buildDotnet (attrs // { type = "aspnetcore"; });
-        buildNetRuntime = attrs: buildDotnet (attrs // { type = "runtime"; });
-        buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
-      };
+      buildDotnetSdk =
+        version:
+        import version {
+          inherit fetchNupkg;
+          buildAspNetCore = attrs: buildDotnet (attrs // { type = "aspnetcore"; });
+          buildNetRuntime = attrs: buildDotnet (attrs // { type = "runtime"; });
+          buildNetSdk = attrs: buildDotnet (attrs // { type = "sdk"; });
+        };
 
       ## Files in versions/ are generated automatically by update.sh ##
-      dotnet_6_0 = import ./versions/6.0.nix buildAttrs;
-      dotnet_7_0 = import ./versions/7.0.nix buildAttrs;
-      dotnet_8_0 = import ./versions/8.0.nix buildAttrs;
-      dotnet_9_0 = import ./versions/9.0.nix buildAttrs;
+      dotnet_6_0 = buildDotnetSdk ./versions/6.0.nix;
+      dotnet_7_0 = buildDotnetSdk ./versions/7.0.nix;
+      dotnet_8_0 = buildDotnetSdk ./versions/8.0.nix;
+      dotnet_9_0 = buildDotnetSdk ./versions/9.0.nix;
 
       runtimeIdentifierMap = {
         "x86_64-linux" = "linux-x64";
@@ -47,7 +49,7 @@ makeScopeWithSplicing' {
 
     in
     {
-      inherit callPackage fetchNupkg;
+      inherit callPackage fetchNupkg buildDotnetSdk;
 
       # Convert a "stdenv.hostPlatform.system" to a dotnet RID
       systemToDotnetRid =
@@ -65,7 +67,7 @@ makeScopeWithSplicing' {
       mkNugetDeps = callPackage ../../../build-support/dotnet/make-nuget-deps { };
       addNuGetDeps = callPackage ../../../build-support/dotnet/add-nuget-deps { };
 
-      dotnet_8 = recurseIntoAttrs (callPackage ./8 { bootstrapSdk = dotnet_8_0.sdk_8_0_1xx; });
+      dotnet_8 = recurseIntoAttrs (callPackage ./8 { });
       dotnet_9 = recurseIntoAttrs (callPackage ./9 { });
     }
     // lib.optionalAttrs config.allowAliases {
diff --git a/pkgs/development/compilers/dotnet/dotnet.nix b/pkgs/development/compilers/dotnet/dotnet.nix
index 7e94f3432f77..c56ff5527982 100644
--- a/pkgs/development/compilers/dotnet/dotnet.nix
+++ b/pkgs/development/compilers/dotnet/dotnet.nix
@@ -5,18 +5,28 @@
   fetchurl,
   releaseManifestFile,
   releaseInfoFile,
+  bootstrapSdkFile,
   allowPrerelease ? false,
   depsFile,
-  bootstrapSdk,
   pkgsBuildHost,
+  buildDotnetSdk,
 }:
 
 let
-  inherit (lib.importJSON releaseInfoFile) tarballHash artifactsUrl artifactsHash;
+  inherit (lib.importJSON releaseInfoFile)
+    tarballHash
+    artifactsUrl
+    artifactsHash
+    bootstrapSdk
+    ;
 
   pkgs = callPackage ./stage1.nix {
-    inherit releaseManifestFile tarballHash depsFile;
-    bootstrapSdk = bootstrapSdk.overrideAttrs (old: {
+    inherit
+      releaseManifestFile
+      tarballHash
+      depsFile
+      ;
+    bootstrapSdk = (buildDotnetSdk bootstrapSdkFile).sdk.overrideAttrs (old: {
       passthru = old.passthru or { } // {
         artifacts = stdenvNoCC.mkDerivation rec {
           name = lib.nameFromURL artifactsUrl ".tar.gz";
@@ -43,7 +53,12 @@ pkgs
   vmr = pkgs.vmr.overrideAttrs (old: {
     passthru = old.passthru // {
       updateScript = pkgsBuildHost.callPackage ./update.nix {
-        inherit releaseManifestFile releaseInfoFile allowPrerelease;
+        inherit
+          releaseManifestFile
+          releaseInfoFile
+          bootstrapSdkFile
+          allowPrerelease
+          ;
       };
     };
   });
diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index cb482d7658cf..cefe8ffd8c30 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -13,6 +13,7 @@
 
   releaseManifestFile,
   releaseInfoFile,
+  bootstrapSdkFile,
   allowPrerelease,
 }:
 
@@ -42,16 +43,33 @@ let
 in
 writeScript "update-dotnet-vmr.sh" ''
   #! ${nix}/bin/nix-shell
-  #! nix-shell -i ${runtimeShell} --pure ${drv}
+  #! nix-shell -i ${runtimeShell} --pure ${drv} --keep UPDATE_NIX_ATTR_PATH
   set -euo pipefail
 
-  query=$(cat <<EOF
-      map(
-          select(
-              ${lib.optionalString (!allowPrerelease) ".prerelease == false and"}
-              .draft == false and
-              (.name | startswith(".NET ${channel}")))) |
-      first | (
+  tag=''${1-}
+
+  if [[ -n $tag ]]; then
+      query=$(cat <<EOF
+          map(
+              select(
+                  (.tag_name == "$tag"))) |
+          first
+  EOF
+      )
+  else
+      query=$(cat <<EOF
+          map(
+              select(
+                  ${lib.optionalString (!allowPrerelease) ".prerelease == false and"}
+                  .draft == false and
+                  (.tag_name | startswith("v${channel}")))) |
+          first
+  EOF
+      )
+  fi
+
+  query="$query "$(cat <<EOF
+      | (
           .tag_name,
           (.assets |
               .[] |
@@ -65,7 +83,7 @@ writeScript "update-dotnet-vmr.sh" ''
   )
 
   (
-      curl -fsL https://api.github.com/repos/dotnet/dotnet/releases | \
+      curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \
       jq -r "$query" \
   ) | (
       read tagName
@@ -75,12 +93,15 @@ writeScript "update-dotnet-vmr.sh" ''
       tmp="$(mktemp -d)"
       trap 'rm -rf "$tmp"' EXIT
 
+      echo ${lib.escapeShellArg (toString ./update.sh)} \
+          -o ${lib.escapeShellArg (toString bootstrapSdkFile)} --sdk foo
+
       cd "$tmp"
 
-      curl -fsL "$releaseUrl" -o release.json
+      curl -fsSL "$releaseUrl" -o release.json
       release=$(jq -r .release release.json)
 
-      if [[ "$release" == "${release}" ]]; then
+      if [[ -z $tag && "$release" == "${release}" ]]; then
           >&2 echo "release is already $release"
           exit
       fi
@@ -91,13 +112,13 @@ writeScript "update-dotnet-vmr.sh" ''
       tarballHash=$(nix-hash --to-sri --type sha256 "''${prefetch[0]}")
       tarball=''${prefetch[1]}
 
-      curl -L "$sigUrl" -o release.sig
+      curl -fssL "$sigUrl" -o release.sig
 
       export GNUPGHOME=$PWD/.gnupg
       gpg --batch --import ${releaseKey}
       gpg --batch --verify release.sig "$tarball"
 
-      tar --strip-components=1 --no-wildcards-match-slash --wildcards -xzf "$tarball" \*/eng/Versions.props
+      tar --strip-components=1 --no-wildcards-match-slash --wildcards -xzf "$tarball" \*/eng/Versions.props \*/global.json
       artifactsVersion=$(xq -r '.Project.PropertyGroup |
           map(select(.PrivateSourceBuiltArtifactsVersion))
           | .[] | .PrivateSourceBuiltArtifactsVersion' eng/Versions.props)
@@ -112,6 +133,8 @@ writeScript "update-dotnet-vmr.sh" ''
 
       artifactsHash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$artifactsUrl")")
 
+      sdkVersion=$(jq -r .tools.dotnet global.json)
+
       jq --null-input \
           --arg _0 "$tarballHash" \
           --arg _1 "$artifactsUrl" \
@@ -123,5 +146,13 @@ writeScript "update-dotnet-vmr.sh" ''
           }' > "${toString releaseInfoFile}"
 
       cp release.json "${toString releaseManifestFile}"
+
+      cd -
+
+      # needs to be run in nixpkgs
+      ${lib.escapeShellArg (toString ./update.sh)} \
+          -o ${lib.escapeShellArg (toString bootstrapSdkFile)} --sdk "$sdkVersion"
+
+      $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link)
   )
 ''
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 58c307c0a469..8598f1f5d783 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -4,8 +4,6 @@
 
 set -Eeuo pipefail
 
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
 rids=({linux-{,musl-}{arm,arm64,x64},osx-{arm64,x64},win-{arm64,x64,x86}})
 
 release () {
@@ -52,7 +50,7 @@ platform_sources () {
     echo "    };"
 }
 
-nuget_url="$(curl -f "https://api.nuget.org/v3/index.json" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')"
+nuget_url="$(curl -fsSL "https://api.nuget.org/v3/index.json" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')"
 
 generate_package_list() {
     local version="$1" indent="$2"
@@ -199,107 +197,123 @@ netcore_target_packages () {
     generate_package_list "$version" '      ' "${pkgs[@]}"
 }
 
-main () {
-    local pname
-    pname=$(basename "$0")
-    if [[ ! "$*" =~ ^.*[0-9]{1,}\.[0-9]{1,}.*$ ]]; then
-        echo "Usage: $pname [sem-versions]
+usage () {
+    echo "Usage: $pname [[--sdk] [-o output] sem-version] ...
 Get updated dotnet src (platform - url & sha512) expressions for specified versions
 
 Examples:
   $pname 6.0.14 7.0.201    - specific x.y.z versions
   $pname 6.0 7.0           - latest x.y versions
 " >&2
-        exit 1
-    fi
+}
 
-    for sem_version in "$@"; do
-        echo "Generating ./versions/${sem_version}.nix"
-        local patch_specified=false
-        # Check if a patch was specified as an argument.
-        # If so, generate file for the specific version.
-        # If only x.y version was provided, get the latest patch
-        # version of the given x.y version.
-        if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,} ]]; then
-            patch_specified=true
-        elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
-            continue
-        fi
+update() {
+    local -r sem_version=$1 sdk=$2
+    local output=$3
+
+    local patch_specified=false
+    # Check if a patch was specified as an argument.
+    # If so, generate file for the specific version.
+    # If only x.y version was provided, get the latest patch
+    # version of the given x.y version.
+    if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,} ]]; then
+        patch_specified=true
+    elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
+        usage
+        return 1
+    fi
 
-        # Make sure the x.y version is properly passed to .NET release metadata url.
-        # Then get the json file and parse it to find the latest patch release.
-        local major_minor content major_minor_patch
-        major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
-        content=$(curl -sL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
+    : ${output:="$(dirname "${BASH_SOURCE[0]}")"/versions/$sem_version.nix}
+    echo "Generating $output"
+
+    # Make sure the x.y version is properly passed to .NET release metadata url.
+    # Then get the json file and parse it to find the latest patch release.
+    local major_minor content major_minor_patch
+    major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
+    content=$(curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
+    if [[ -n $sdk ]]; then
+        major_minor_patch=$(
+            jq -r --arg version "$sem_version" '
+                .releases[] |
+                select(.sdks[].version == $version) |
+                ."release-version"' <<< "$content")
+    else
         major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -r '."latest-release"' <<< "$content")
-        local major_minor_underscore=${major_minor/./_}
+    fi
+    local major_minor_underscore=${major_minor/./_}
+
+    local release_content aspnetcore_version runtime_version
+    local -a sdk_versions
 
-        local release_content aspnetcore_version runtime_version
-        release_content=$(release "$content" "$major_minor_patch")
-        aspnetcore_version=$(jq -r '."aspnetcore-runtime".version' <<< "$release_content")
-        runtime_version=$(jq -r '.runtime.version' <<< "$release_content")
-        local -a sdk_versions
+    release_content=$(release "$content" "$major_minor_patch")
+    aspnetcore_version=$(jq -r '."aspnetcore-runtime".version' <<< "$release_content")
+    runtime_version=$(jq -r '.runtime.version' <<< "$release_content")
+
+    if [[ -n $sdk ]]; then
+        sdk_versions=("$sem_version")
+    else
         mapfile -t sdk_versions < <(jq -r '.sdks[] | .version' <<< "$release_content" | sort -rn)
+    fi
 
-        # If patch was not specified, check if the package is already the latest version
-        # If it is, exit early
-        if [ "$patch_specified" == false ] && [ -f "./versions/${sem_version}.nix" ]; then
-            local current_version
-            current_version=$(nix-instantiate --eval -E "(import ./versions/${sem_version}.nix { \
-            buildAspNetCore = { ... }: {}; \
-            buildNetSdk = { ... }: {}; \
-            buildNetRuntime = { ... }: {}; \
-            fetchNupkg = { ... }: {}; \
-            }).release_${major_minor_underscore}" | jq -r)
-
-            if [[ "$current_version" == "$major_minor_patch" ]]; then
-                echo "Nothing to update."
-                continue
-            fi
+    # If patch was not specified, check if the package is already the latest version
+    # If it is, exit early
+    if [ "$patch_specified" == false ] && [ -f "$output" ]; then
+        local current_version
+        current_version=$(nix-instantiate --eval -E "(import $output { \
+        buildAspNetCore = { ... }: {}; \
+        buildNetSdk = { ... }: {}; \
+        buildNetRuntime = { ... }: {}; \
+        fetchNupkg = { ... }: {}; \
+        }).release_${major_minor_underscore}" | jq -r)
+
+        if [[ "$current_version" == "$major_minor_patch" ]]; then
+            echo "Nothing to update."
+            return
         fi
+    fi
 
-        local aspnetcore_files runtime_files
-        aspnetcore_files="$(release_files "$release_content" .\"aspnetcore-runtime\")"
-        runtime_files="$(release_files "$release_content" .runtime)"
+    local aspnetcore_files runtime_files
+    aspnetcore_files="$(release_files "$release_content" .\"aspnetcore-runtime\")"
+    runtime_files="$(release_files "$release_content" .runtime)"
 
-        local channel_version support_phase
-        channel_version=$(jq -r '."channel-version"' <<< "$content")
-        support_phase=$(jq -r '."support-phase"' <<< "$content")
+    local channel_version support_phase
+    channel_version=$(jq -r '."channel-version"' <<< "$content")
+    support_phase=$(jq -r '."support-phase"' <<< "$content")
 
-        local aspnetcore_sources runtime_sources
-        aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
-        runtime_sources="$(platform_sources "$runtime_files")"
+    local aspnetcore_sources runtime_sources
+    aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
+    runtime_sources="$(platform_sources "$runtime_files")"
 
-        result=$(mktemp)
-        trap "rm -f $result" TERM INT EXIT
+    result=$(mktemp)
+    trap "rm -f $result" TERM INT EXIT
 
-        (
-            echo "{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
+    (
+        echo "{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
 
 # v$channel_version ($support_phase)
 
 let
   commonPackages = ["
-            aspnetcore_packages "${aspnetcore_version}"
-            netcore_packages "${runtime_version}"
-            echo "  ];
+        aspnetcore_packages "${aspnetcore_version}"
+        netcore_packages "${runtime_version}"
+        echo "  ];
 
   hostPackages = {"
-            for rid in "${rids[@]}"; do
-                echo "    $rid = ["
-                netcore_host_packages "${runtime_version}" "$rid"
-                echo "    ];"
-            done
-            echo "  };
+        for rid in "${rids[@]}"; do
+            echo "    $rid = ["
+            netcore_host_packages "${runtime_version}" "$rid"
+            echo "    ];"
+        done
+        echo "  };
 
   targetPackages = {"
-            for rid in "${rids[@]}"; do
-                echo "    $rid = ["
-                aspnetcore_target_packages "${aspnetcore_version}" "$rid"
-                netcore_target_packages "${runtime_version}" "$rid"
-                echo "    ];"
-            done
-            echo "  };
+        for rid in "${rids[@]}"; do
+            echo "    $rid = ["
+            aspnetcore_target_packages "${aspnetcore_version}" "$rid"
+            netcore_target_packages "${runtime_version}" "$rid"
+            echo "    ];"
+        done
+        echo "  };
 
 in rec {
   release_$major_minor_underscore = \"$major_minor_patch\";
@@ -314,37 +328,68 @@ in rec {
     $runtime_sources
   };"
 
-            local -A feature_bands
-            unset latest_sdk
-
-            for sdk_version in "${sdk_versions[@]}"; do
-                local sdk_base_version=${sdk_version%-*}
-                local feature_band=${sdk_base_version:0:-2}xx
-                # sometimes one release has e.g. both 8.0.202 and 8.0.203
-                [[ ! ${feature_bands[$feature_band]+true} ]] || continue
-                feature_bands[$feature_band]=$sdk_version
-                local sdk_files sdk_sources
-                sdk_files="$(release_files "$release_content" ".sdks[] | select(.version == \"$sdk_version\")")"
-                sdk_sources="$(platform_sources "$sdk_files")"
-                local sdk_attrname=sdk_${feature_band//./_}
-                [[ -v latest_sdk ]] || local latest_sdk=$sdk_attrname
-
-                echo "
+        local -A feature_bands
+        unset latest_sdk
+
+        for sdk_version in "${sdk_versions[@]}"; do
+            local sdk_base_version=${sdk_version%-*}
+            local feature_band=${sdk_base_version:0:-2}xx
+            # sometimes one release has e.g. both 8.0.202 and 8.0.203
+            [[ ! ${feature_bands[$feature_band]+true} ]] || continue
+            feature_bands[$feature_band]=$sdk_version
+            local sdk_files sdk_sources
+            sdk_files="$(release_files "$release_content" ".sdks[] | select(.version == \"$sdk_version\")")"
+            sdk_sources="$(platform_sources "$sdk_files")"
+            local sdk_attrname=sdk_${feature_band//./_}
+            [[ -v latest_sdk ]] || local latest_sdk=$sdk_attrname
+
+            echo "
   $sdk_attrname = buildNetSdk {
     version = \"${sdk_version}\";
     $sdk_sources
     inherit commonPackages hostPackages targetPackages;
   };"
-            done
+        done
 
+        if [[ -n $sdk ]]; then
             echo "
+  sdk = sdk_$major_minor_underscore;
+"
+        fi
+
+        echo "
   sdk_$major_minor_underscore = $latest_sdk;
 }"
         )> "${result}"
 
-        cp "${result}" "./versions/${sem_version}.nix"
-        echo "Generated ./versions/${sem_version}.nix"
-    done
+        cp "${result}" "$output"
+    echo "Generated $output"
+}
+
+main () {
+    local pname sdk output
+    pname=$(basename "$0")
+
+        sdk=
+        output=
+
+        while [ $# -gt 0 ]; do
+            case $1 in
+                --sdk)
+                    shift
+                    sdk=1
+                    ;;
+                -o)
+                    shift
+                    output=$1
+                    shift
+                    ;;
+                *)
+                    update "$1" "$sdk" "$output"
+                    shift
+                    ;;
+            esac
+        done
 }
 
 main "$@"
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index e111d1a8dbc2..8d2044c7424e 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -2,6 +2,7 @@
   clangStdenv,
   lib,
   fetchurl,
+  fetchpatch,
   dotnetCorePackages,
   jq,
   curl,
@@ -54,6 +55,12 @@ let
 
   _icu = if isDarwin then darwin.ICU else icu;
 
+  # error NU1903: Package 'System.Text.Json' 8.0.4 has a known high severity vulnerability,
+  disableNU1903 = fetchpatch {
+    url = "https://github.com/dotnet/sdk/pull/44028.patch";
+    hash = "sha256-r6AOhXhwT8ar3aS0r5CA9sPiBsp3pnnPIVO+5l5CUGM=";
+  };
+
 in
 stdenv.mkDerivation rec {
   pname = "dotnet-vmr";
@@ -218,6 +225,9 @@ stdenv.mkDerivation rec {
         -s //Project -t elem -n Import \
         -i \$prev -t attr -n Project -v "${./patch-npm-packages.proj}" \
         src/aspnetcore/eng/DotNetBuild.props
+
+      # patch is from sdk repo where vmr bits are in src/SourceBuild/content
+      patch -p4 < ${disableNU1903}
     ''
     + lib.optionalString (lib.versionAtLeast version "9") ''
       # https://github.com/dotnet/source-build/issues/3131#issuecomment-2030215805
