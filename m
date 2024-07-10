From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: fix
Date: Wed, 10 Jul 2024 07:53:37 +0000
Message-ID: <325954.rc1671800368@nixpkgs.nixlore.dev>
In-Reply-To: <325954.patch.3392a08c3317@nixpkgs.nixlore.dev>
References: <325954@nixpkgs.nixlore.dev> <325954.patch.3392a08c3317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325954#discussion_r1671800368
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -122,10 +122,10 @@ let
>      else versionsImport.${baseName}.libVersion.version;
>  
>    wxGTK = wxGTK32;
> -  python = python3;
> +  python = python311;

I suggest to add a code comment explaining the change:
  ```
  # KiCAD depends on wxWidgets, which uses distutils (removed in Python 3.12)
  # See also: https://github.com/wxWidgets/Phoenix/issues/2104
  # Eventually, wxWidgets should support Python 3.12: https://github.com/wxWidgets/Phoenix/issues/2553
  # Until then, we use Python 3.11 which still includes distutils
  ```
