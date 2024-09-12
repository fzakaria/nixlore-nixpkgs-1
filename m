From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Thu, 12 Sep 2024 14:03:52 +0000
Message-ID: <336801.rc1756941779@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1730349607@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1730349607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1756941779
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      --replace-fail "os.path.expanduser(\"~\")" "\"/var/empty\""
> +    substituteInPlace \
> +      PyObjCTest/test_methodaccess.py \
> +      --replace-fail "testClassThroughInstance2" \
> +      "disable_testClassThroughInstance2"
> +  '';
> +  preBuild = commonPreBuildDarwinMinVersion;
> +  # XXX: We’re turning tests off, because they’re mostly working (0.54% failures among 4,600 tests),

I fixed the tests, comments were outdated and reflected the thought process of the one who pointed them out
