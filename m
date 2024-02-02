From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Fri, 02 Feb 2024 02:48:52 +0000
Message-ID: <285657.rc1475452635@nixpkgs.nixlore.dev>
In-Reply-To: <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev> <285657.patch.8ac146b3c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#discussion_r1475452635
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pkgs.cmake
> +    qtbase
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE:STRING=Release"
> +    "-DALIZA_QT_VERSION:STRING=5"
> +    "-DITK_DIR:STRING=${pkgs.itk}"

I think it would be good to avoid importing `pkgs`

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, wrapQtAppsHook
, itk
, cmake
, qtbase
}:

stdenv.mkDerivation rec {
  pname = "aliza";
  version = "1.9.7";

  src = fetchFromGitHub {
    owner = "AlizaMedicalImaging";
    repo = "AlizaMS";
    rev = "v${version}";
    sha256 = "sha256-bambl3NP42KEwh6NPb8jhQlGqaUCSt6QuzUmmBnEAQw=";
  };

  nativeBuildInputs = [
    wrapQtAppsHook
  ];

  buildInputs = [
    itk
    cmake
    qtbase
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE:STRING=Release"
    "-DALIZA_QT_VERSION:STRING=5"
    "-DITK_DIR:STRING=${itk}"
```
