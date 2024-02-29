From: "jcfj" <jcfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.email-validator: 2.1.0 -> 2.1.1
Date: Thu, 29 Feb 2024 06:12:25 +0000
Message-ID: <291925.c1970475456@nixpkgs.nixlore.dev>
In-Reply-To: <291925@nixpkgs.nixlore.dev>
References: <291925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291925#issuecomment-1970475456
X-GitHub-Login: jcfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream reissued their 2.1.0 tarball

If upstream is known to do these things (I seems that also happened to 2.0.0), wouldn't it be better to reference the release by commit instead of by tag? (This is not a rhetoric question. I'm somewhat new to nix and really asking.)


For reference: 
* 2.1.1 currently points to 676e0ab8def3cbee6fc212ad66cd55c22a66df41
* Upstream changes to 2.1.0:
  ```diff
  diff -Naur archived/email_validator/version.py python-email-validator-2.1.0/email_validator/version.py
  --- archived/email_validator/version.py	2024-02-29 15:02:17.132118331 +0900
  +++ python-email-validator-2.1.0/email_validator/version.py	2023-10-23 19:04:32.000000000 +0900
  @@ -1 +1 @@
  -__version__ = "2.1.0"
  +__version__ = "2.1.0.post1"
  diff -Naur archived/setup.cfg python-email-validator-2.1.0/setup.cfg
  --- archived/setup.cfg	2024-02-29 15:02:17.132118331 +0900
  +++ python-email-validator-2.1.0/setup.cfg	2023-10-23 19:04:32.000000000 +0900
  @@ -27,7 +27,7 @@
   install_requires =
       dnspython>=2.0.0 # optional if deliverability check isn't needed
       idna>=2.0.0
  -python_requires = >=3.7
  +python_requires = >=3.8
   
   [options.package_data]
   * = py.typed
  ```
  resulting in 
  ```
  error: hash mismatch in fixed-output derivation '/nix/store/793322din6hg2lxzf4ns5xqkh818l79a-source.drv':
           specified: sha256-58DuQslADM7glrnlSSP6TtIDTlwuS0/GK8+izatqDxI=
              got:    sha256-gL2I5MfBNqDR4IWg5KJ8OV0j4XfeV0QHNXMtaAkfB+Q=
  ```
