From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mechanize: add patch for python 3.13
Date: Tue, 29 Jul 2025 17:38:59 +0000
Message-ID: <416299.c3133448309@nixpkgs.nixlore.dev>
In-Reply-To: <416299@nixpkgs.nixlore.dev>
References: <416299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416299#issuecomment-3133448309
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this on [current `nixos-25.05` tip](https://github.com/NixOS/nixpkgs/blob/13e8d35b7d6028b7198f8186bc0347c6abaa2701/pkgs/development/python-modules/mechanize/default.nix), so I think it needs a backport
```
$ nix flake metadata
Inputs:
└───nixpkgs: github:NixOS/nixpkgs/13e8d35b7d6028b7198f8186bc0347c6abaa2701?narHash=sha256-uDCFHeXdRIgJpYmtcUxGEsZ%2BhYlLPBhR83fdU%2BvbC1s%3D (2025-07-26 00:31:52)
```
```
error: builder for '/nix/store/m9i64jniss5f528y1ml3rjg946vf9lrj-python3.13-mechanize-0.4.10.drv' failed with exit code 1;
       last 25 log lines:
       > test/test_response.py:10                                                                  
       >   /build/mechanize-0.4.10/test/test_response.py:10: PytestCollectionWarning: cannot collect test class 'TestUnSeekable' because it has a __init__ constructor (from: test/test_response.py)
       >     class TestUnSeekable:                                                                                                                                                                    
       >                                                                                           
       > test/test_response.py:36
       >   /build/mechanize-0.4.10/test/test_response.py:36: PytestCollectionWarning: cannot collect test class 'TestUnSeekableResponse' because it has a __init__ constructor (from: test/test_respon
se.py)                                                                                                                                                                                                
       >     class TestUnSeekableResponse(TestUnSeekable):                                                                                                                                            
       >                                                                                                                                                                                              
       > test/test_cookies.py: 4 warnings                                                                                                                                                             
       > test/test_headers.py: 9 warnings                                                                                                                                                             
       >   /build/mechanize-0.4.10/mechanize/_headersutil.py:237: DeprecationWarning: 'maxsplit' is passed as positional argument
       >     k, v = re.split(r"\s*=\s*", param, 1)
       >                              
       > test/test_html.py::test_html_response
       >   /nix/store/d9m22qpwksl20r7317q5infyvq3ikwma-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/python.py:163: PytestReturnNotNoneWarning: Expected None, but test/test_html.py::t
est_html_response returned <response_seek_wrapper at 0xfffff4e42b50 whose wrapped object = <closeable_response at 0xfffff4e12e60 whose fp = <_io.BytesIO object at 0xfffff4e39ee0>>>, which will be an
 error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(              
       >                 
       > test/test_urllib2.py::test_response
       >   /nix/store/d9m22qpwksl20r7317q5infyvq3ikwma-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/python.py:163: PytestReturnNotNoneWarning: Expected None, but test/test_urllib2.py
::test_response returned <response_seek_wrapper at 0xfffff4e40250 whose wrapped object = <closeable_response at 0xfffff4d66780 whose fp = <_io.BytesIO object at 0xfffff4e3b1f0>>>, which will be an e
rror in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(
       >                            
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================                                                                                                             
       > FAILED test/test_cookies.py::CookieTests::test_missing_name - assert '"spam"; path...rd; version=0' == '"spam"; path...rd; version=0'
       > =========== 1 failed, 249 passed, 3 deselected, 19 warnings in 1.26s ===========                                                                                                             
       For full logs, run:           
         nix log /nix/store/m9i64jniss5f528y1ml3rjg946vf9lrj-python3.13-mechanize-0.4.10.drv
```
