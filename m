From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: ps always reports failure exit code
Date: Wed, 23 Sep 2026 16:52:09 +0000
Message-ID: <374909.c5798977015@nixpkgs.nixlore.dev>
In-Reply-To: <374909@nixpkgs.nixlore.dev>
References: <374909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374909#issuecomment-5798977015
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could a shared fix in the Darwin ps package definition make sense? that way affected packages don’t need their own workarounds

maybe a shared runtime provider that delegates to /bin/ps with handling for sandboxed builds. /bin/ps is excluded from the default Darwin sandbox paths and host-dependency allowlist [oxlint execution failure and its workaround as an example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ox/oxlint/package.nix#L72-L82).

Looking further ahead, the macOS support proposed in [uutils/procps#162](https://github.com/uutils/procps/issues/162) could offer another/better? option if implemented
