From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: 5.1.0 -> 5.1.1
Date: Tue, 17 Dec 2024 21:45:13 +0000
Message-ID: <365231.c2549704270@nixpkgs.nixlore.dev>
In-Reply-To: <365231@nixpkgs.nixlore.dev>
References: <365231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365231#issuecomment-2549704270
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could probably be simplified... but just tried and it worked. 

  ```nix
dotnetFlags =
    lib.optionals stdenv.hostPlatform.isx86_64 [ "-p:Runtimeidentifier=linux-x64" ]
    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "-p:Runtimeidentifier=linux-arm64" ];
```
