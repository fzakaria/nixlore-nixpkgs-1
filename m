From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: fix frontend build on darwin
Date: Wed, 03 Jan 2024 22:57:47 +0000
Message-ID: <278377.c1876082403@nixpkgs.nixlore.dev>
In-Reply-To: <278377@nixpkgs.nixlore.dev>
References: <278377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278377#issuecomment-1876082403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the darwin build still fails, this time with something different

```
npm ERR! /nix/store/c7572j92n3fmh9b61s2aha8kn22fqkl5-libcxx-16.0.6-dev/include/c++/v1/new:355:14: error: no member named 'aligned_alloc' in the global namespace
npm ERR!     return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
npm ERR!            ~~^
npm ERR! In file included from ../src/backend/Backend.cc:1:
npm ERR! ../src/backend/Backend.h:60:14: warning: private field 'backend' is not used [-Wunused-private-field]
npm ERR!     Backend* backend;
npm ERR!              ^
npm ERR! 1 warning and 1 error generated.
```

Couldn't reproduce this issue on linux when after I picked the linked PR.
