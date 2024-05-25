From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 25 May 2024 17:33:02 +0000
Message-ID: <311198.rc1614788658@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.729f34a0c8df@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.729f34a0c8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1614788658
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -51,13 +51,14 @@ stdenv.mkDerivation rec {
> [...]
>      dbus-python
>      mutagen
>      pygobject3
>      pycairo
>      gst-python
> -  ]) ++ lib.optional deviceDetectionSupport udisks
> +  ] ++ lib.optional (pythonAtLeast "3.10") berkeleydb
> +  ++ lib.optional (pythonOlder "3.9") bsddb3)

`pythonOlder` is `<` not `<=`, so if you had Python 3.9, you wouldn't have either of the two packages.
It should probably be `pythonOlder "3.10"`
