From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.guestfs: 1.40.1 -> 1.40.2; mark broken on 3.13
Date: Wed, 14 May 2025 06:34:23 +0000
Message-ID: <406620.rc2088155596@nixpkgs.nixlore.dev>
In-Reply-To: <406620.patch.8f60e7ea6f0a@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev> <406620.patch.8f60e7ea6f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620#discussion_r2088155596
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
> @@ -31,5 +32,6 @@ buildPythonPackage rec {
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ grahamc ];
>      inherit (libguestfs.meta) platforms;
> +    broken = pythonOlder "3.12"; # FIXME: "error: implicit declaration of function 'PyEval_ThreadsInitialized'" on Python 3.13.

This is fixed in 1.42 https://bugzilla.redhat.com/show_bug.cgi?id=2343777
