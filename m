From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 19:53:45 +0000
Message-ID: <298757.rc1552340724@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.5c6326e5ba24@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.5c6326e5ba24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1552340724
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
> @@ -70,8 +98,9 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A sensu/nagios plugin using WMI to query Windows hosts";
> -    homepage = "http://edcint.co.nz/checkwmiplus";
> -    license = licenses.gpl2;
> +    homepage = "https://edcint.co.nz/checkwmiplus/";
> +    license = licenses.gpl2Only;

The header of `check_wmi_plus.pl` from the latest tarball says:

```
# This program is free software; you can redistribute it and/or
# modify it under the terms of the GNU General Public License
# as published by the Free Software Foundation; either version 2
# of the License, or (at your option) any later version.
```

```suggestion
    license = licenses.gpl2Plus;
```
