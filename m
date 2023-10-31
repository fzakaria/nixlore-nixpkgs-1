From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python311Packages.shapely:_2.0.1_=E2=86=92_2.0.?= =?utf-8?q?2?=
Date: Tue, 31 Oct 2023 16:27:06 +0000
Message-ID: <263989.rc1377865879@nixpkgs.nixlore.dev>
In-Reply-To: <263989.rc1375276452@nixpkgs.nixlore.dev>
References: <263989@nixpkgs.nixlore.dev> <263989.rc1375276452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263989#discussion_r1377865879
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -45,7 +45,10 @@ buildPythonPackage rec {
>    ];
>  
>    preCheck = ''
> -    rm -r shapely # prevent import of local shapely

As the main investigator of #255262, I personally prefer `cd $out` - if we suspect upstream doesn't install all tests, perhaps we can check that by listing what gets installed in the package vs what's in the source? I doubt upstream won't install either all of none.

In any case, a link to https://github.com/NixOS/nixpkgs/issues/255262 near the workaround (which ever you'd eventually choose) would be great.
