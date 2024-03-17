From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Sun, 17 Mar 2024 16:49:49 +0000
Message-ID: <292761.c2002536219@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-2002536219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This happens because 3rd party themes have not been updated to use the QT6 version. 
> There are 2 options:
> 1. Set the sddm package back to older package. This is needed because enabling the plasma6 module also sets the sddm package to the newer kdePackages.sddm package.
> ```nix
> services.xserver.displayManager.sddm.package = libsForQt5.sddm
> ```
> Another option is to keep using kdePackages.sddm, but override it and pass in qt5 libraries, as it will automatically enable the QT6 flag for SDDM if the QT libraries version is 6
> 
> 2. Port the theme you are using to QT6. For most themes, it only consists of:
> - Replacing all 'import QtGraphicalEffects' with  'import Qt5Compat.GraphicalEffects'
> - Adding a metadata.desktop file at the theme root folder (if it doesn't already have one) and add 'QtVersion=6'

This is right. Maybe this issue can be closed then.
