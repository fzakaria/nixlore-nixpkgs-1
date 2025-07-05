From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.4.3 -> 1.4.4
Date: Sat, 05 Jul 2025 15:29:01 +0000
Message-ID: <422218.c3039181870@nixpkgs.nixlore.dev>
In-Reply-To: <422218@nixpkgs.nixlore.dev>
References: <422218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422218#issuecomment-3039181870
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add this to get around the build failure, for now?

```nix
  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    "-DBTOP_LTO=OFF"
  ];
```
