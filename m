From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Thu, 01 Aug 2024 15:12:46 +0000
Message-ID: <326406.c2263323265@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2263323265
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using `overrideSDK`?

No, I used:
```
buildPythonPackage rec {
[...]
  buildInputs =
    [...]
    ++ lib.optionals stdenv.isDarwin (
      with darwin.apple_sdk_12_3.frameworks;
      [
        Cocoa
      ]
    )
```
(from `materialx`)
