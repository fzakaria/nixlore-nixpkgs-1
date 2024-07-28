From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.changefinder: drop nose dependency
Date: Sun, 28 Jul 2024 17:11:42 +0000
Message-ID: <330311.rc1694286675@nixpkgs.nixlore.dev>
In-Reply-To: <330311.patch.a0fe0bf949ae@nixpkgs.nixlore.dev>
References: <330311@nixpkgs.nixlore.dev> <330311.patch.a0fe0bf949ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330311#discussion_r1694286675
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/changefinder/fix_test_invocation.patch b/pkgs/development/python-modules/changefinder/fix_test_invocation.patch
> @@ -0,0 +1,18 @@
> [...]
> +index 85a9f4e..9150a90 100644
> +--- a/test/test.py
> ++++ b/test/test.py
> +@@ -15,11 +15,13 @@ class TestChangeFinder():
> +                                      np.random.rand(300)])
> + 
> +     def test_changefinder(self):
> ++        self.setup()

The [pytest documentation](https://docs.pytest.org/en/7.1.x/how-to/nose.html) suggests that it should automatically be calling the `setup()` method for nose compatibility. Do you have any idea why that’s not working? I’ll try to look into it if not.
