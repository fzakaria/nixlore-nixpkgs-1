From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Sun, 25 Aug 2024 13:32:36 +0000
Message-ID: <336801.rc1730349607@nixpkgs.nixlore.dev>
In-Reply-To: <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1730349607
X-GitHub-Login: SuperSandro2000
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

Just disable the broken tests instead of not running them at all
