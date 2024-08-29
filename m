From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-36 -> 7.1.1-37
Date: Thu, 29 Aug 2024 13:53:39 +0000
Message-ID: <337328.c2317729839@nixpkgs.nixlore.dev>
In-Reply-To: <337328@nixpkgs.nixlore.dev>
References: <337328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337328#issuecomment-2317729839
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke python3.pksg.willow.
```
willow> ____________ TestWandOperations.test_save_as_jpeg_with_icc_profile _____________
willow> 
willow> self = <tests.test_wand.TestWandOperations testMethod=test_save_as_jpeg_with_icc_profile>
willow> 
willow>     def test_save_as_jpeg_with_icc_profile(self):
willow>         images = ["colorchecker_sRGB.jpg", "colorchecker_ECI_RGB_v2.jpg"]
willow>         for img_name in images:
willow>             with open(f"tests/images/{img_name}", "rb") as f:
willow>                 image = WandImage.open(JPEGImageFile(f))
willow>     
willow>             icc_profile = image.get_icc_profile()
willow> >           self.assertIsNotNone(icc_profile)
willow> E           AssertionError: unexpectedly None
willow> 
willow> tests/test_wand.py:169: AssertionError
willow> ____________ TestWandOperations.test_save_as_webp_with_icc_profile _____________
willow> 
willow> self = <tests.test_wand.TestWandOperations testMethod=test_save_as_webp_with_icc_profile>
willow> 
willow>     @unittest.skipIf(no_webp_support, "ImageMagick was built without WebP support")
willow>     def test_save_as_webp_with_icc_profile(self):
willow>         images = ["colorchecker_sRGB.jpg", "colorchecker_ECI_RGB_v2.jpg"]
willow>         for img_name in images:
willow>             with open(f"tests/images/{img_name}", "rb") as f:
willow>                 image = WandImage.open(JPEGImageFile(f))
willow>     
willow>             icc_profile = image.get_icc_profile()
willow> >           self.assertIsNotNone(icc_profile)
willow> E           AssertionError: unexpectedly None
willow> 
willow> tests/test_wand.py:416: AssertionError
```
https://github.com/wagtail/Willow/issues/150
