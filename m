From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: let script options accept scripts as strings
Date: Sun, 06 Oct 2024 06:59:47 +0000
Message-ID: <344644.rc1788931805@nixpkgs.nixlore.dev>
In-Reply-To: <344644.rc1788637994@nixpkgs.nixlore.dev>
References: <344644@nixpkgs.nixlore.dev> <344644.rc1788637994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344644#discussion_r1788931805
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -499,29 +499,29 @@ in {
>              '';
>            };
>            preGetSourcesScript = mkOption {
> -            type = types.nullOr types.path;
> +            type = types.nullOr (types.either types.str types.path);

It is. But a script is not necessarily a valid path. With this change it is possible to write the config like this.
```nix
preBuildScript = ''echo Hello World'';
```
This way, one does not need to copy the script files to the remote machine that neither has gitlab-runner nor nix installed. Gitlab-runner will just execute the commands via SSH.
