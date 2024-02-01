From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Wrap executables in environment containing numpy
Date: Thu, 01 Feb 2024 07:19:09 +0000
Message-ID: <285391.c1920656015@nixpkgs.nixlore.dev>
In-Reply-To: <285391@nixpkgs.nixlore.dev>
References: <285391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285391#issuecomment-1920656015
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are adding packages on `PYTHONPATH` for tests - https://github.com/NixOS/nixpkgs/blob/bc9d4a18e6bdb85d435b73002d50762ba7d1742a/pkgs/development/libraries/gdal/default.nix#L206 . This might explain the fact that tests are passing.


Content of that `PYTHONPATH` is following (numpy is at the end):

```
/nix/store/dyl7f7v3cfi7j9d4z42pn2ss0bgw0r33-python3.11-setuptools-69.0.2/lib/python3.11/site-packages:/nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/lib/python3.11/site-packages:/nix/store/yjwcmiq2nv1a36h9g02lmj5zpyrdcwks-python3.11-pytest-7.4.3/lib/python3.11/site-packages:/nix/store/3pc2r6g5sikxlz2nn7lpidfn8b6zvvs3-python3.11-iniconfig-2.0.0/lib/python3.11/site-packages:/nix/store/2f44311bksw58c0cnzgsrvh9ha3gvv7g-python3.11-packaging-23.2/lib/python3.11/site-packages:/nix/store/h0bkymwqrc7zdf0n1jd1asw2mqrqy5kp-python3.11-pluggy-1.3.0/lib/python3.11/site-packages:/nix/store/4x4vyj14siki84i7hfpivv1iapw18cps-python3.11-pytest-env-1.1.3/lib/python3.11/site-packages:/nix/store/app3589pn4wdk1dbyji4lzxbfpm5i3ng-python3.11-filelock-3.13.1/lib/python3.11/site-packages:/nix/store/21w8irygqj3q4rh3n8iip9n8zd3lw8sw-python3.11-lxml-4.9.4/lib/python3.11/site-packages:/nix/store/vglknnlh6wjnpy9zmdmp8lphv0515339-python3.11-numpy-1.26.2/lib/python3.11/site-packages
```
