From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Sat, 22 Feb 2025 07:11:26 +0000
Message-ID: <384032.rc1966461580@nixpkgs.nixlore.dev>
In-Reply-To: <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev> <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#discussion_r1966461580
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/generic.nix b/pkgs/by-name/si/signal-desktop/generic.nix
> @@ -101,6 +106,8 @@ stdenv.mkDerivation rec {
>      downloadToTemp = true;
>      nativeBuildInputs = [

I would only use the required archive tool for the platform:
```suggestion
   nativeBuildInputs =
      [ asar ]
      ++ lib.optionals (ARCH == "arm64") [ libarchive ]
      ++ lib.optionals (ARCH == "x64") [ dpkg ];
```
