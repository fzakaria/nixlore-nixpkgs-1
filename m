From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:31:55 +0000
Message-ID: <381975.rc1955742334@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1955716281@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1955716281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955742334
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -1,47 +1,54 @@
> [...]
> +    ++ lib.optionals withTruststore [
> +      python3Packages.truststore
> +    ]
> +    ++ lib.optionals withDeltaUpdates [
> +      python3Packages.cbor2
> +      python3Packages.pyzstd
> +      python3Packages.xxhash
> +    ];

I'm not a huge fan of unnecessary `with`, but seeing as every package in `pythonPath` is in the `python3Packages` scope I could be persuaded.

This kinda makes me wish for a list-equivalent to `inherit`, the current workaround is pretty ugly:

```nix
pythonPath = builtins.attrValues (
  {
    inherit (python3Packages)
      filelock
      urllib3
      xlib
      ;
  }
  // lib.optionalAttrs withTruststore {
    inherit (python3Packages) truststore;
  }
  // lib.optionalAttrs withDeltaUpdates {
    inherit (python3Packages)
      cbor2
      pyzstd
      xxhash
      ;
  }
);
```

vs

```nix
pythonPath =
  with python3Packages;
  [
    filelock
    urllib3
    xlib
  ]
  ++ lib.optionals withTruststore [
    truststore
  ]
  ++ lib.optionals withDeltaUpdates [
    cbor2
    pyzstd
    xxhash
  ];
```
