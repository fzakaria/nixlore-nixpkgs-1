From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Switch to upstream build system: ninja
Date: Mon, 16 Jun 2025 09:21:51 +0000
Message-ID: <405384.c2975750619@nixpkgs.nixlore.dev>
In-Reply-To: <405384@nixpkgs.nixlore.dev>
References: <405384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405384#issuecomment-2975750619
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've got busy.

> Mumble switch build generator to ninja

The build generator here is CMake. Ninja is the build system.

> Since upstream is using ninja, we should too for compatibility

CMake is used to generate the build system files and it serves as abstraction layer. Thus it doesn't matter if ninja or make files are generated as both are just executing the commands. No compatibility issues should appear just by using another build system. That would be very concerning otherwise. So that's not a proper reason.

I've compared the build times of Make and Ninja and on my side there is a significant difference. Though, that could be because of some caches or something.

Without this patch (Make)

```
$ time nix-build -A mumble
...
real	7m3,248s
user	0m6,500s
sys	0m2,037s
```

With this patch (Ninja)

```
$ time nix-build -A mumble
...
real	5m57,618s
user	0m4,574s
sys	0m1,799s
```

Please do the comparison as well and add your results here.
