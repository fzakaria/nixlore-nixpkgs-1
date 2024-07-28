From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.changefinder: drop nose dependency
Date: Sun, 28 Jul 2024 17:23:33 +0000
Message-ID: <330311.rc1694288207@nixpkgs.nixlore.dev>
In-Reply-To: <330311.rc1694286675@nixpkgs.nixlore.dev>
References: <330311@nixpkgs.nixlore.dev> <330311.rc1694286675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330311#discussion_r1694288207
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

Ah, they removed the support: <https://docs.pytest.org/en/stable/deprecations.html#support-for-tests-written-for-nose>.

Could you rename `def setup(self):` (and `def teardown(self):` if any) to `def setup_method(self):`? That should make it just work without having to patch the individual tests.
