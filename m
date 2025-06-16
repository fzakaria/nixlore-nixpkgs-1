From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker: use new shell completions
Date: Mon, 16 Jun 2025 08:18:07 +0000
Message-ID: <417067.rc2149325725@nixpkgs.nixlore.dev>
In-Reply-To: <417067.patch.13fc7e4d50ed@nixpkgs.nixlore.dev>
References: <417067@nixpkgs.nixlore.dev> <417067.patch.13fc7e4d50ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417067#discussion_r2149325725
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -332,9 +332,10 @@ rec {
>            ''
>            + ''
>              # completion (cli)
> -            installShellCompletion --bash ./contrib/completion/bash/docker
> -            installShellCompletion --fish ./contrib/completion/fish/docker.fish
> -            installShellCompletion --zsh  ./contrib/completion/zsh/_docker
> +            installShellCompletion --cmd docker \

This breaks cross-compilation because the docker executable will be built for a different architecture and can't be run, see https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded .

```
Running phase: installPhase
/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/bin/docker: line 8: /nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/libexec/docker/docker: cannot execute binary file: Exec format error
/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/bin/docker: line 8: /nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/libexec/docker/docker: Success
/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/bin/docker: line 8: /nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/libexec/docker/docker: cannot execute binary file: Exec format error
/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/bin/docker: line 8: /nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/libexec/docker/docker: Success
/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/bin/docker: line 8: /nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/libexec/docker/docker: cannot execute binary file: Exec format error
/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/bin/docker: line 8: /nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/libexec/docker/docker: Success
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/xd3lhda2g9gv3yzld1wq6k2cignmjysm-docker-aarch64-unknown-linux-gnu-28.2.2/share/bash-completion/completions/docker.bash' does not exist or has zero size
```
