From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Mon, 04 Mar 2024 01:16:28 +0000
Message-ID: <293135.rc1510476935@nixpkgs.nixlore.dev>
In-Reply-To: <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r1510476935
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -134,6 +136,7 @@ let
>        "--localstatedir=/var"
>        "--enable-systemd"
>        "--enable-pam"
> +      (if enablePython then "--enable-pyzfs" else "")

```suggestion
      (lib.optionalString enablePython "--enable-pyzfs")
```
