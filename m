From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sat, 22 Feb 2025 21:17:19 +0000
Message-ID: <384329.rc1966604500@nixpkgs.nixlore.dev>
In-Reply-To: <384329.r2635291436@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.r2635291436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966604500
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/fix-qtbase-url.patch b/pkgs/development/python-modules/py7zr/fix-qtbase-url.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/tests/test_concurrent.py
> ++++ b/tests/test_concurrent.py
> +@@ -33,7 +33,7 @@
> +     ),
> +     (
> +         "qtbase.7z",
> +-        "http://qt.mirrors.tds.net/qt/online/qtsdkrepository/"
> ++        "http://download.qt.io/online/qtsdkrepository/"

Same. This could be:

```nix
postPatch = ''
  # Replace inaccessible mirror (qt.mirrors.tds.net):
  substituteInPlace tests/test_concurrent.py \
      --replace-fail 'http://qt.mirrors.tds.net/qt/' \
                     'http://download.qt.io/'
'';
```

(also, minor nit: "unaccessible" should be "inaccessible")

Q: can this be `https` instead of `http`?
