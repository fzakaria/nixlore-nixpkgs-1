From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi: 0.24.2 -> 0.26.1
Date: Fri, 19 Jul 2024 14:26:52 +0000
Message-ID: <325720.c2239306645@nixpkgs.nixlore.dev>
In-Reply-To: <325720@nixpkgs.nixlore.dev>
References: <325720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325720#issuecomment-2239306645
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from [ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.325720&attempt_id=30e17ec7-427f-4b10-ba8b-f33f9356b8e9): 
```
value: UnsupportedPlatform(MismatchingVersion { required: "__osx", required_version: Version { version: [[0], [13], [0]], local: [] }, local_version: Version { version: [[0], [10], [16]], local: [] } })
```

I don't know darwin, but perhaps this works?


```
  buildRustPackage' = rustPlatform.buildRustPackage.override {
    stdenv = if stdenv.isDarwin then overrideSDK stdenv "13.0" else stdenv;
  };
```
