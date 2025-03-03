From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: support `lib.extendMkDerivation`
Date: Mon, 03 Mar 2025 09:01:45 +0000
Message-ID: <385830.c2693685120@nixpkgs.nixlore.dev>
In-Reply-To: <385830@nixpkgs.nixlore.dev>
References: <385830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385830#issuecomment-2693685120
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
phpPackages.php-parallel-lint.overrideAttrs (
  previousAttrs:
  {
    composerVendor = previousAttrs.composerVendor.overrideAttrs (
      previousAttrs: {
        vendorHash = "new vendorHash";
      });
  })
```

and

```nix
phpPackages.php-parallel-lint.overrideAttrs (
  previousAttrs:
  {
    composerVendor = previousAttrs.composerVendor.overrideAttrs (
      previousAttrs: {
        outputHash = "new vendorHash";
      });
  })
```

still work.

The core issue is, which way of overriding is officially supported?

> There should be one-- and preferably only one --obvious way to do it.

And it/its change require documentation.
