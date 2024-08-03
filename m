From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Sat, 03 Aug 2024 06:49:01 +0000
Message-ID: <326406.c2266555430@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2266555430
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! That was helpful. I did override `stdenv` but the error stayed the same. Maybe it is something unrelated to this SDK?
For reference, this is what I did:
```
let
  stdenv' =
    if stdenv.isDarwin then overrideSDK stdenv "12.3" else stdenv;
in
buildPythonPackage rec {
[...]
  stdenv = stdenv';
[...]
```
When building, it builds all the `12_3` related frameworks, so I'm pretty sure it overrides the `stdenv` as it should
