From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Sat, 09 Nov 2024 04:20:17 +0000
Message-ID: <349714.rc1835272139@nixpkgs.nixlore.dev>
In-Reply-To: <349714.rc1826610842@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.rc1826610842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1835272139
X-GitHub-Login: khaneliman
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

Platforms should represent what upstream supports. If it doesn't build we should mark it as a badPlatforms. The error looks like it just might need tweaking to fix. 

```bash
    >               ^^^^^^^^^^^^^^^^^
       > NameError: name 'bdist_rpm_options' is not defined. Did you mean: 'bdist_mac_options'?
