From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.21.0 -> 0.22.0
Date: Mon, 11 Mar 2024 23:07:09 +0000
Message-ID: <293938.c1989612969@nixpkgs.nixlore.dev>
In-Reply-To: <293938@nixpkgs.nixlore.dev>
References: <293938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293938#issuecomment-1989612969
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
[nix-shell:/dev/shm/nixpkgs-review/pr-293938]$ cat results/sunshine/share/applications/sunshine.desktop | grep ^Exec|  head -n1
Exec=/usr/bin/env systemctl start --u sunshine
```

bump LGTM, but could you patch the desktop entry to not assume FHS? Assume `systemctl` is available in `PATH`, because a nix-store path will cause other problems
