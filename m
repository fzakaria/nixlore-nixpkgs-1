From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 25 Mar 2024 19:28:43 +0000
Message-ID: <295646.rc1538128881@nixpkgs.nixlore.dev>
In-Reply-To: <295646.r1958605159@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.r1958605159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538128881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-providers/lxd-socket-path.patch b/pkgs/development/python-modules/craft-providers/lxd-socket-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/craft_providers/lxd/installer.py
> ++++ b/craft_providers/lxd/installer.py
> +@@ -108,7 +108,7 @@ def is_user_permitted() -> bool:
> + 
> +     :returns: True if user has correct permissions.
> +     """
> +-    return os.access("/var/snap/lxd/common/lxd/unix.socket", os.O_RDWR)
> ++    return os.access("/var/lib/lxd/unix.socket", os.O_RDWR)

We can probably use substituteInPlace instead of this patch.
