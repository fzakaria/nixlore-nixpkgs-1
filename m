From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 01:02:07 +0000
Message-ID: <392426.rc2013178220@nixpkgs.nixlore.dev>
In-Reply-To: <392426.rc2013127688@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev> <392426.rc2013127688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#discussion_r2013178220
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qr-backup/disable-fragile-regression-tests.patch b/pkgs/by-name/qr/qr-backup/disable-fragile-regression-tests.patch
> @@ -0,0 +1,41 @@
> [...]
> +index c57744cde0ef..72a3498d06ac 100644
> +--- a/tests/test.py
> ++++ b/tests/test.py
> +@@ -195,6 +195,7 @@ BLESSED_OUTPUT = {
> +     '1K zeros, self-check': 'c952b0a40d1fa655b367b274672e0a9b1d56fc034fc690230a0ad842bc4eef53',
> +     '1K random, self-check': '0b330dbdabb7f987cff35d262d2e8512506eff5ae010b9c9918251de26f5d633',
> + }
> ++BLESSED_OUTPUT = dict.fromkeys(BLESSED_OUTPUT, None)

Also, `--fast` is surprisingly fast.

I’ve replaced my janky patch with this for now:
```nix
  patches = [
    # Backported from the upstream master branch so we can `doCheck` on
    # the latest release version without needing to vendor a patch to
    # disable the fragile regression tests
    (fetchpatch {
      name = "0001-Rename-from-regression-to-reproducibility-tests.patch";
      url = "https://github.com/za3k/qr-backup/commit/ec8ab373110de62d2e1f6f47c9a34e9e1a73c571.patch";
      hash = "sha256-93wxmCeH3qxZkDLZa9giMGUmVHdXSitXzet6WnAbQRw=";
    })
    (fetchpatch {
      name = "0002-Add-fast-option-to-tests.patch";
      url = "https://github.com/za3k/qr-backup/commit/e7d028eb4fddaa7f8628c88e1604d5e64f546389.patch";
      hash = "sha256-5Ib+bs+ciqH1z0kvHBD7PrefTTwD6nWk+6pEPqxc9uU=";
    })
  ];
```
(Commented as ‘regression’ still since ‘reproducibility’ may have special meaning to Nix users)
