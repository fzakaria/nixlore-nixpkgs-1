From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: x86_64-unknown-linux-gnu-nolibc-gcc with `hostPlatform` and `buildPlatform` gcc arch set
Date: Thu, 22 Oct 2026 20:16:01 +0000
Message-ID: <291271.c6350349608@nixpkgs.nixlore.dev>
In-Reply-To: <291271@nixpkgs.nixlore.dev>
References: <291271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291271#issuecomment-6350349608
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a discourse but to build with ricing flags you need:
```
  nixpkgs.hostPlatform = {
    gcc.arch = "znver3";
    gcc.tune = "znver3";
    system = "x86_64-linux";
  };
```
or similar. Also don't do this, it's a bad idea, you'll be the only tester and many things won't even build.
Even with default flags it's not guaranteed it will build, despite the reproducible build promises.
If you want to just disable caches there's an easier way that is unrelated to any of this.
