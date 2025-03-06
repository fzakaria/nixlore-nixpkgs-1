From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cns11643-kai: init at 0-unstable-2025-01-13
Date: Thu, 06 Mar 2025 16:40:05 +0000
Message-ID: <363429.rc1983707190@nixpkgs.nixlore.dev>
In-Reply-To: <363429.patch.53249b4d4ba2@nixpkgs.nixlore.dev>
References: <363429@nixpkgs.nixlore.dev> <363429.patch.53249b4d4ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363429#discussion_r1983707190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cns11643-kai/package.nix b/pkgs/by-name/cn/cns11643-kai/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "cns11643-kai";
> +  version = "0-unstable-2024-09-13";
> +
> +  src = fetchzip {
> +    url = "https://www.cns11643.gov.tw/opendata/Fonts_Kai.zip";
> +    hash = "sha256-zKFzqCbf41hbg3G6ShGJTsA8YgsTbw3SHEETn476LZA=";
> +  };

It seems this source zip changed since you packaged the font.

```
trying https://www.cns11643.gov.tw/opendata/Fonts_Kai.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100 54.3M  100 54.3M    0     0   185k      0  0:04:59  0:04:59 --:--:--  212k
       > unpacking source archive /build/Fonts_Kai.zip
       > error: zip file must contain a single file or directory.
       > hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
```
I would suggest to use an archived version
