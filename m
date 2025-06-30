From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: protobuf_21 -> protobuf
Date: Mon, 30 Jun 2025 22:19:56 +0000
Message-ID: <419335.c3020990859@nixpkgs.nixlore.dev>
In-Reply-To: <419335@nixpkgs.nixlore.dev>
References: <419335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419335#issuecomment-3020990859
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Watching the build more closely, I did see

```
-- CMAKE_CXX_STANDARD=11 is too old to support protobuf(31.1.0) and/or abseil-cpp. Use C++17 or later. Turning HAVE_PROTOBUF off
```

That shouldn't be the default language version for these compilers and I don't see anything in the derivation setting it.

@SuperSandro2000 would you happen to know if the language standard for C/C++ is set somewhere by default by Nix or its toolchain wrappers?
