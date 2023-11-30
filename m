From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Thu, 30 Nov 2023 23:52:14 +0000
Message-ID: <271076.c1834890840@nixpkgs.nixlore.dev>
In-Reply-To: <271076@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#issuecomment-1834890840
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a version I made which builds from source
> 
> ```nix
> { lib
> , buildPythonPackage
> , fetchFromGitHub
> 
> , defusedxml
> , pillow
> , fonttools
> 
> , pytestCheckHook
> , pytest-cov
> , qrcode
> , camelot
> , uharfbuzz
> , qpdf
> }:
> 
> buildPythonPackage rec {
>   pname = "fpdf2";
>   version = "2.7.6";
>   pyproject = true;
> 
>   src = fetchFromGitHub {
>     owner = "py-pdf";
>     repo = "fpdf2";
>     rev = version;
>     hash = "sha256-wiCKmS+GlrYV2/6TEdXUbmWIMWU4hyzswFJZR9EOWxc=";
>   };
> 
>   postPatch = ''
>     substituteInPlace setup.cfg \
>       --replace "--cov=fpdf --cov-report=xml" ""
>   '';
> 
>   propagatedBuildInputs = [
>     defusedxml
>     pillow
>     fonttools
>   ];
> 
>   nativeCheckInputs = [
>     pytestCheckHook
>     qrcode
>     camelot
>     uharfbuzz
>     qpdf # not actually needed, but helps with debugging hash mismatches
>   ];
> 
>   disabledTestPaths = [
>     "test/table/test_table_extraction.py" # tabula-py not packaged yet
>     "test/signing/test_sign.py" # endesive not packaged yet
>   ];
> 
>   disabledTests = [
>     "test_png_url" # tries to download file
>     "test_page_background" # tries to download file
>     "test_share_images_cache" # uses timing functions
>     # tests with hash mismatches
>     "test_encrypt_font"
>     "test_add_font_otf"
>     "test_charmap_first_999_chars"
>     "test_fallback_font_with_overriden_get_fallback_font"
>   ];
> 
>   meta = {
>     homepage = "https://github.com/py-pdf/fpdf2";
>     description = "Simple PDF generation for Python";
>     license = lib.licenses.lgpl3;
>     maintainers = with lib.maintainers; [ jfvillablanca ];
>   };
> }
> ```
> 
> even if you don't use this, you'll see that we also have `pillow` as a dependency. (`defusedxml` is a dependency of `pillow`, but I put it here anyway, because I like listing everything upstream specifies)
> 
> (also, `qpdf` is not a python package)
> 
> Personally, I'd go with the build from source, because it checks >1000 tests. (there are some which are failing because the pdfs are not exactly the same)

That's informative! Thanks!
Would you mind if I use your version

I was actually having trouble with running the tests and I am reluctant with using `doCheck = false;`. And I keep having build trouble with something about PEP 517 when the checks were enabled 

When I used this expression for my use case, it was fine but it is suboptimal for `nixpkgs`

## I have a few questions:

- Is this for disabling filesystem tests?
```nix
  postPatch = ''
    substituteInPlace setup.cfg \
      --replace "--cov=fpdf --cov-report=xml" ""
  '';
```

- is `disabledTestPaths` for disabling whole test files and/or directories with test files and is `disabledTests` for specific test functions only?
- and did you manually check each test to determine which tests are pure?
