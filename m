From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yabridge build fails with unknown compiler error
Date: Thu, 03 Apr 2025 22:56:47 +0000
Message-ID: <395533.c2777169608@nixpkgs.nixlore.dev>
In-Reply-To: <395533@nixpkgs.nixlore.dev>
References: <395533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395533#issuecomment-2777169608
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this a problem with the latest update of wine.

Running `wineg++` directly just results in a segfault:

```
> nix shell github:NixOS/nixpkgs/nixpkgs-unstable#wineWowPackages.staging -c wineg++
fish: Job 1, 'nix shell github:NixOS/nixpkgs/…' terminated by signal SIGSEGV (Address boundary error)
```

For now, I'd recommend pinning a flake input to an older version of wine (older than 9.22) like `nixpkgs/0e82ab234249d8eee3e8c91437802b32c74bb3fd#wineWowPackages.staging`.

See https://www.nixhub.io/packages/wineWowPackages.staging
