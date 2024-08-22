From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Thu, 22 Aug 2024 14:28:20 +0000
Message-ID: <312884.rc1727169522@nixpkgs.nixlore.dev>
In-Reply-To: <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev> <312884.patch.daa7ca66e663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#discussion_r1727169522
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connectorx/default.nix b/pkgs/development/python-modules/connectorx/default.nix
> @@ -0,0 +1,59 @@
> +{ lib, buildPythonPackage, rustPlatform, pytestCheckHook,
> +
> +fetchFromGitHub,
> +
> +krb5, openssl,

I guess you want to add pkgs.krb5 but not pkgs.python3Packages.krb5.
I recommend that you add it as `krb5-c` and call this package as follows.

```
connectorx = callPackage ../development/python-modules/connectorx {
  krb5-c = pkgs.krb5;
};
```

See also https://github.com/NixOS/nixpkgs/pull/333058
