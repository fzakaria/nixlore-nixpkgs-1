From: "helsinki-Jo" <helsinki-Jo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Tue, 20 May 2025 10:44:47 +0000
Message-ID: <395906.rc2097638075@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030246797@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2097638075
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -31,50 +18,76 @@ buildGoModule rec {
>      hash = "sha256-a2Igy4DS3fYTvPW1vvDrH/DjMQ4lG9cm/P3mFr+y9s4=";
>    };
>  
> +  vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
> +
> +  # For patchShebangs.
> +  buildInputs = [ bash ];

Btw, this breaks `gitlab-runner-clear-docker-cache.service`
```
systemd[1]: Starting Prune gitlab-runner docker resources...
gitlab-runner-clear-docker-cache-start[2042345]: /usr/bin/env: ‘bash’: No such file or directory
systemd[1]: gitlab-runner-clear-docker-cache.service: Main process exited, code=exited, status=127/n/a
systemd[1]: gitlab-runner-clear-docker-cache.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Prune gitlab-runner docker resources.
```

Using `bash` in `buildInputs` lets `/usr/bin/env` actually find `bash`:
```
systemd[1]: Starting Prune gitlab-runner docker resources...
gitlab-runner-clear-docker-cache-start[2043472]: Check and remove all unused containers (both dangling and unreferenced)
gitlab-runner-clear-docker-cache-start[2043472]: -----------------------------------------------------------------------
gitlab-runner-clear-docker-cache-start[2043511]: Total reclaimed space: 0B
systemd[1]: gitlab-runner-clear-docker-cache.service: Deactivated successfully.
systemd[1]: Finished Prune gitlab-runner docker resources.
```
