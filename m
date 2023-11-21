From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{shiboken6,pyside6}: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 11:50:53 +0000
Message-ID: <265987.rc1400459148@nixpkgs.nixlore.dev>
In-Reply-To: <265987.patch.f272f575abdb@nixpkgs.nixlore.dev>
References: <265987@nixpkgs.nixlore.dev> <265987.patch.f272f575abdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265987#discussion_r1400459148
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -1,29 +1,18 @@
> [...]
> -    # Needed to build against qt 6.5.3, until pyside 6.5.3 is released
> -    (fetchpatch2 {
> -      url = "https://code.qt.io/cgit/pyside/pyside-setup.git/patch/sources/pyside6?id=63ef7628091c8827e3d0d688220d3ae165587eb2";
> -      hash = "sha256-TN1xdBkrzZhNontShMC1SKyJK6a8fOk/Di3zX3kv5+I=";
> -      stripLen = 2;
> -    })
> -  ];
> +  sourceRoot = "pyside-setup-everywhere-src-${lib.versions.majorMinor version}/sources/${pname}";

```suggestion
  sourceRoot = "pyside-setup-everywhere-src-${lib.removeSuffix ".0" version}/sources/${pname}";
```

Rationale: since 6.5.2 used the full version, but 6.6.0 only uses 6.6, it seems stripping the .0 instead of using majorMinor is the more long-lasting option here
