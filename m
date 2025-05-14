From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caffe: fix compatibility with glog 0.7.x
Date: Wed, 14 May 2025 15:12:09 +0000
Message-ID: <404313.c2880615994@nixpkgs.nixlore.dev>
In-Reply-To: <404313@nixpkgs.nixlore.dev>
References: <404313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404313#issuecomment-2880615994
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the patch the best I could, glog is now found on darwin (tested on ventura x86_64)

However, the package does not build with Clang (due to `std::random_shuffle` being missing, seemingly removed in C++17 but for some reason still present in gcc?) and does not link with GCC (using `gccStdenv`); considering this, I wonder if it's even a good idea to keep the package since it's really outdated and relies on flaky stuff

Clang log: https://pastebin.com/1bDnqtJn
GCC log: https://pastebin.com/4idM5Nq8
