From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: Don't show update dialog by default
Date: Sat, 01 Feb 2025 20:44:43 +0000
Message-ID: <378396.rc1938342605@nixpkgs.nixlore.dev>
In-Reply-To: <378396.patch.dbdc5f0a4aa6@nixpkgs.nixlore.dev>
References: <378396@nixpkgs.nixlore.dev> <378396.patch.dbdc5f0a4aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378396#discussion_r1938342605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -39,6 +39,8 @@
>    wxGTK31,
>    xorg,
>    withSystemd ? stdenv.hostPlatform.isLinux,
> +  # By default, orca-slicer automatically checks if a new version is available on startup, presumably so that users remember to update. This doesn't really apply when orca-slicer is obtained using nix, so disable it by default in the nix package
> +  doVersionCheck ? false,

```suggestion
```
we absolutely do not require a setting for this. We patch this unconditionally out of many packages.
