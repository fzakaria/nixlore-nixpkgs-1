From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 09:41:33 +0000
Message-ID: <287497.rc1485930975@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485930975
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, qt6
> +#, wrapQtAppsHook
> +, extra-cmake-modules
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "one-click-backup";
> +  version = "1.2.2.1";

This version doesn't exist on the remote. The latest pushed tag is [1.2.2](https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/tree/1.2.2?ref_type=tags).

```
error: builder for '/nix/store/c4v512z51l29bh34avhq53hbbjgh4ak3-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://gitlab.com/api/v4/projects/dev-nis%2Fnis-one-click-backup-qt/repository/archive.tar.gz?sha=1.2.2.1
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0    32    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix-store -l /nix/store/c4v512z51l29bh34avhq53hbbjgh4ak3-source.drv'.
error: 1 dependencies of derivation '/nix/store/s3glb7bvls4n7snil7mjayl5wyax75gk-one-click-backup-1.2.2.1.drv' failed to build
```
