From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Sat, 02 Nov 2024 18:02:36 +0000
Message-ID: <349714.rc1826610842@nixpkgs.nixlore.dev>
In-Reply-To: <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1826610842
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,21 +1,26 @@
> [...]
> -  dependencies = with pythonPackages; [ configparser pyqt6 psutil requests
> +  dependencies = with pythonPackages; [ arrow configparser pyqt6 psutil requests
>       beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
>  
> +  # Use wrapQtAppsHook to wrap the app properly
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
> +
>    meta = with lib; {

Set platforms = linux. Doesn't build on Mac.
