From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin: drop broken/unused miscellanea
Date: Fri, 23 May 2025 21:06:08 +0000
Message-ID: <400406.c2905819106@nixpkgs.nixlore.dev>
In-Reply-To: <400406@nixpkgs.nixlore.dev>
References: <400406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400406#issuecomment-2905819106
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks when building tauri apps locally since SetFile is required I would say make a function so the user can make aliases to commands.

like:

```
  fakeSystemDep = name: pkgs.lib.overrideDerivation
    (pkgs.writeScriptBin name ''
      #!${pkgs.runtimeShell}
      echo >&2 "$@"
    '')
    (drv: {
      name = "${name}-stub";
    });
```
