From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: fix shell completion
Date: Sun, 01 Sep 2024 16:04:44 +0000
Message-ID: <332696.rc1740154424@nixpkgs.nixlore.dev>
In-Reply-To: <332696.patch.099f709d9ec2@nixpkgs.nixlore.dev>
References: <332696@nixpkgs.nixlore.dev> <332696.patch.099f709d9ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332696#discussion_r1740154424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -46,6 +46,13 @@ buildGoModule rec {
> [...]
>      installShellCompletion completion/{bash,fish,zsh}/*
> +
> +    substituteInPlace $out/share/bash-completion/completions/task.bash \
> +      --replace-warn 'complete -F _task task' 'complete -F _task task go-task'
> +    substituteInPlace $out/share/fish/vendor_completions.d/task.fish \
> +      --replace-warn 'complete -c $GO_TASK_PROGNAME' 'complete -c $GO_TASK_PROGNAME -c go-task'
> +    substituteInPlace $out/share/zsh/site-functions/_task \
> +      --replace-warn '#compdef task' '#compdef task go-task'

This should be using --replace-fail to fail the build if it mismatches.
