From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Thu, 19 Jun 2025 23:04:29 +0000
Message-ID: <417836.c2989329667@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-2989329667
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change causes `python3Packages.purl` to fail during `pytestCheckPhase`. Here's the (partial) build log:
```
python3.12-purl> Running phase: pytestCheckPhase
python3.12-purl> Executing pytestCheckPhase
python3.12-purl> pytest flags: ''
python3.12-purl> ============================= test session starts ==============================
python3.12-purl> platform linux -- Python 3.12.10, pytest-8.3.5, pluggy-1.5.0 -- /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12
python3.12-purl> cachedir: .pytest_cache
python3.12-purl> rootdir: /build/source
python3.12-purl> configfile: pytest.ini
python3.12-purl> collected 169 items / 2 errors
python3.12-purl> ==================================== ERRORS ====================================
python3.12-purl> ______________________ ERROR collecting purl/template.py _______________________
python3.12-purl> import file mismatch:
python3.12-purl> imported module 'purl.template' has this __file__ attribute:
python3.12-purl>   /nix/store/rbl9a5g6i2qdd29wk6cdbkrlal9m3109-python3.12-purl-1.6/lib/python3.12/site-packages/purl/template.py
python3.12-purl> which is not the same as the test file we want to collect:
python3.12-purl>   /build/source/purl/template.py
python3.12-purl> HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
python3.12-purl> _________________________ ERROR collecting purl/url.py _________________________
python3.12-purl> import file mismatch:
python3.12-purl> imported module 'purl.url' has this __file__ attribute:
python3.12-purl>   /nix/store/rbl9a5g6i2qdd29wk6cdbkrlal9m3109-python3.12-purl-1.6/lib/python3.12/site-packages/purl/url.py
python3.12-purl> which is not the same as the test file we want to collect:
python3.12-purl>   /build/source/purl/url.py
python3.12-purl> HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
python3.12-purl> =========================== short test summary info ============================
python3.12-purl> ERROR purl/template.py
python3.12-purl> ERROR purl/url.py
python3.12-purl> !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
python3.12-purl> ============================== 2 errors in 0.22s ===============================
```

The directory layout of [the purl project](https://github.com/codeinthehole/purl) is:
```tree
/nix/store/jndlv70z4957bsvxzd3q65x3g9b51cx8-source
├── AUTHORS
├── docs
│   ├── build_docs.sh
│   ├── conf.py
│   ├── index.rst
│   └── Makefile
├── .gitignore
├── LICENSE
├── makefile
├── MANIFEST.in
├── purl
│   ├── __init__.py
│   ├── template.py
│   └── url.py
├── pytest.ini
├── README.rst
├── requirements.txt
├── setup.cfg
├── setup.py
├── tests
│   ├── __init__.py
│   ├── test_expansion.py
│   ├── test_template.py
│   ├── test_url.py
│   └── test_utils.py
├── tox.ini
└── .travis.yml

4 directories, 24 files

```

The `purl` module is placed directly under project root instead of, which might be why pytest tries to collect it.
