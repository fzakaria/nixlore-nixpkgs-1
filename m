From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Tue, 03 Jun 2025 05:49:22 +0000
Message-ID: <412370.rc2122775991@nixpkgs.nixlore.dev>
In-Reply-To: <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev> <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370#discussion_r2122775991
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recuperabit/package.nix b/pkgs/by-name/re/recuperabit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "recuperabit";
> +  version = "1.1.6-unstable-2025-03-02";

The title of this PR: `recuperabit: init at 1.1.6`

Consider adding `versionCheckHook` if you prefer the stable release. The `--help` option shows the version number.
```console
> nix run .#recuperabit -- --help
     ___                                ___ _ _
    | _ \___ __ _  _ _ __  ___ _ _ __ _| _ |_) |_
    |   / -_) _| || | '_ \/ -_) '_/ _` | _ \ |  _|
    |_|_\___\__|\_,_| .__/\___|_| \__,_|___/_|\__|
                    |_|   v1.1.6
    (c) 2014-2021, Andrea Lazzarotto <andrea.lazzarotto@gmail.com>
    Released under the GPLv3

usage: recuperabit [-h] [-s SAVEFILE] [-w] [-o OUTPUTDIR] path

Reconstruct the directory structure of possibly damaged filesystems.

positional arguments:
  path                  path to the disk image

options:
  -h, --help            show this help message and exit
  -s SAVEFILE, --savefile SAVEFILE
                        path of the scan save file
  -w, --overwrite       force overwrite of the save file
  -o OUTPUTDIR, --outputdir OUTPUTDIR
```
If you prefer unstable version such as current diff, please update the commit message and PR title. `recuperabit: init at 1.1.6-unstable-2025-03-02`

The [current commit](https://github.com/NixOS/nixpkgs/pull/412370/commits/835eb7af67da8387ee072ef743b2594708777c26) message is also inconsistent with this package.

![image](https://github.com/user-attachments/assets/23bb750b-492e-40a7-b696-5c743288085c)
