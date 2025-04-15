From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docling: 2.28.4 -> 2.30.0, unbreak build
Date: Tue, 15 Apr 2025 20:39:37 +0000
Message-ID: <398949.rc2045442818@nixpkgs.nixlore.dev>
In-Reply-To: <398949.rc2045432454@nixpkgs.nixlore.dev>
References: <398949@nixpkgs.nixlore.dev> <398949.rc2045432454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398949#discussion_r2045442818
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesserocr/fix-test.patch b/pkgs/development/python-modules/tesserocr/fix-test.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- i/tests/test_api.py
> ++++ w/tests/test_api.py
> +@@ -83,7 +83,7 @@ class TestTessBaseApi(unittest.TestCase):
> +         self._api.End()
> +         self._api.InitFull(configs=configs, variables=vars_)
> +         # assert file_type from box.train and custom edges_childarea
> +-        self.assertEqual(self._api.GetVariableAsString("file_type"), ".bl")
> ++        self.assertEqual(self._api.GetVariableAsString("file_type"), ".tif")

I wanted to use that in the beginning. But... since this is a bug upstream, I thought that making a patch would make more sense.
