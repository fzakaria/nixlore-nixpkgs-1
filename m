From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: 271 -> 273
Date: Tue, 16 Jul 2024 14:50:01 +0000
Message-ID: <324888.c2231115925@nixpkgs.nixlore.dev>
In-Reply-To: <324888@nixpkgs.nixlore.dev>
References: <324888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324888#issuecomment-2231115925
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build due to a test failure, likely not this PR's fault:
```
=================================== FAILURES ===================================
_______________________________ test_has_visuals _______________________________

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffee7fc3bc0>
image1 = <<class 'abc.JPEGImageFile'> /build/diffoscope-272/tests/data/test1.jpg>
image2 = <<class 'abc.JPEGImageFile'> /build/diffoscope-272/tests/data/test2.jpg>

    @skip_unless_tools_exist("img2txt", "convert", "identify")
    def test_has_visuals(monkeypatch, image1, image2):
        monkeypatch.setattr(Config(), "compute_visual_diffs", True)
        jpg_diff = image1.compare(image2)
>       assert len(jpg_diff.details) == 2
E       assert 1 == 2
E        +  where 1 = len([<Difference Image content -- Image content []>])
E        +    where [<Difference Image content -- Image content []>] = <Difference /build/diffoscope-272/tests/data/test1.jpg -- /build/diffoscope-272/tests/data/test2.jpg [<Difference Image content -- Image content []>]>.details

tests/comparators/test_jpeg_image.py:87: AssertionError
----------------------------- Captured stderr call -----------------------------
WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"
```
