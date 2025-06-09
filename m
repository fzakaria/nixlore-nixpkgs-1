From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocmakelsp: wrap with cmake
Date: Mon, 09 Jun 2025 11:28:19 +0000
Message-ID: <414872.c2955516718@nixpkgs.nixlore.dev>
In-Reply-To: <414872@nixpkgs.nixlore.dev>
References: <414872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414872#issuecomment-2955516718
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a case where cmake can't be found in the PATH when developing CMake projects

User find a very small bug in CMakeLists.txt, then

```sh
git clone XXX
cd XXX
nix-shell -p neocmakelsp
$EDITOR CMakeLists.txt
```

to fix it. Because the bug is so small, he doesn't want to use cmake to build it.

Unfortunately, neocmakelsp cannot work, he has to

```sh
git clone XXX
cd XXX
nix-shell -p neocmakelsp cmake
$EDITOR CMakeLists.txt
```

Because neocmakelsp cannot work without cmake. then cmake is its dependence.
