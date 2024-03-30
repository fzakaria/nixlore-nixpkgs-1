From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rerun-sdk: fix -liconv on darwin
Date: Sat, 30 Mar 2024 22:15:11 +0000
Message-ID: <300142.c2028481545@nixpkgs.nixlore.dev>
In-Reply-To: <300142@nixpkgs.nixlore.dev>
References: <300142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300142#issuecomment-2028481545
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin, adding the following fixes the build:

```
  buildInputs = lib.optionals stdenv.isDarwin [
    libiconv
    darwin.apple_sdk.frameworks.AppKit
    darwin.apple_sdk.frameworks.CoreServices
  ];
```
