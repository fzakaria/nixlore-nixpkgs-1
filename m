From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .
Date: Sun, 20 Apr 2025 17:55:17 +0000
Message-ID: <397573.c2817274249@nixpkgs.nixlore.dev>
In-Reply-To: <397573@nixpkgs.nixlore.dev>
References: <397573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397573#issuecomment-2817274249
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late response.

I got a hash mismatch when building.

```console
NIXPKGS_ALLOW_UNFREE=1 nix build github:NixOS/nixpkgs?ref=refs/pull/397573/head#eduli --no-link --print-out-paths -L --impure
eduli> trying https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/MoeLI-3.0.zip
eduli>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
eduli>                                  Dload  Upload   Total   Spent    Left  Speed
eduli> 100 3149k  100 3149k    0     0  1485k      0  0:00:02  0:00:02 --:--:-- 1486k
eduli> unpacking source archive /build/MoeLI-3.0.zip
error: hash mismatch in fixed-output derivation '/nix/store/8m9w3kc7q2wdy9dsmh4nwqy9cb66r9wn-eduli-3.0.drv':
         specified: sha256-/X5jPtjOvJTUbiKV5r2dWIFL5ft0iemdwj+Zt+Q13OA=
            got:    sha256-bDQtLugYPWwJJNusBLEJrgIVufocRK4NIR0CCGaTkyw=
error: 1 dependencies of derivation '/nix/store/p9jm73v6j17jdyxj5qclh2x33p0dkkrr-eduli-3.0.drv' failed to build
```

If this didn't happen before the merge of this PR, it might indicates that the upstream tarball suffers hash instability.
