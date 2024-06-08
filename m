From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: init at 1.1.0
Date: Sat, 08 Jun 2024 13:43:49 +0000
Message-ID: <318243.c2156042489@nixpkgs.nixlore.dev>
In-Reply-To: <318243@nixpkgs.nixlore.dev>
References: <318243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318243#issuecomment-2156042489
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heisfer with these changes it builds on `aarch64-darwin`:

```
 nativeBuildInputs = [ pkg-config ];

  buildInputs = 
  [ openssl ] 
  ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk_11_0.frameworks.Security
    darwin.apple_sdk_11_0.frameworks.AppKit
  ];
  ```
  
Both `pkg-config` and `openssl` are needed by Darwin to have a successful build
