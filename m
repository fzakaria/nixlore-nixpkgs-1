From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: sort the meson options, enable strictDeps
Date: Sat, 12 Dec 2026 16:04:55 +0000
Message-ID: <594846.c7655196612@nixpkgs.nixlore.dev>
In-Reply-To: <594846@nixpkgs.nixlore.dev>
References: <594846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846#issuecomment-7655196612
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-instantiate --eval --strict --json -A systemd.mesonFlags | jq 'sort[]' -r > after.txt
$ git checkout HEAD~2
$ nix-instantiate --eval --strict --json -A systemd.mesonFlags | jq 'sort[]' -r > before.txt
$ diff before.txt after.txt
5a6
> -Dbashcompletiondir=
21a23
> -Dgshadow=true
24a27
> -Didn=true
33a37
> -Dlibc=glibc
110a115,116
> -Dvmlinux-h-path=
> -Dvmlinux-h=disabled
115a122
> -Dzshcompletiondir=
```

Ie. this PR only adds flags set to their default values.
