From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kde-cli-tools: install a symlink to kdesu in bin
Date: Fri, 05 Jul 2024 12:10:48 +0000
Message-ID: <324779.c2210765301@nixpkgs.nixlore.dev>
In-Reply-To: <324779@nixpkgs.nixlore.dev>
References: <324779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324779#issuecomment-2210765301
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes no sense because kdesu is not SUID anyway. Why do you need this?

It could be made SUID in system configuration:

```nix
    environment.systemPackages = [ pkgs.kdePackages.kde-cli-tools ];
    security.wrappers.kdesud = {
      source = "${pkgs.kdePackages.kdesu}/libexec/kf6/kdesud";
      setgid = true;
      owner = "root";
      group = "nogroup";
    };
```

I need this to launch applications as another user with kdesu.

Also, [Plasma5 has it on nixpkgs](https://github.com/NixOS/nixpkgs/pull/93306).
