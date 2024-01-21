From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anbox: fix build
Date: Sun, 21 Jan 2024 14:31:25 +0000
Message-ID: <282603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282603
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anbox: fix build

Errors as:

>  error: redundant move in initialization

fixes https://github.com/NixOS/nixpkgs/issues/282601

Possible fix:

> env.CXXFLAGS = toString [ "-include cstdint" ];

> env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=redundant-move" ];

Problems:
* fails to build with:
  - other GCC versions
  - clang
    > error: no matching constructor for initialization of 'std::unique_lock<std::mutex>'
    > std::unique_lock<std::mutex> lock(mutex);

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282603
base-commit: 2ad3fa0f1b191505c29b36db1b5c411b18060d1b
