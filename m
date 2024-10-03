From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:28:47 +0000
Message-ID: <346043.rc1786063060@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.40d415f4df55@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.40d415f4df55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786063060
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/darwin-min-version-hook/setup-hook.sh b/pkgs/os-specific/darwin/darwin-min-version-hook/setup-hook.sh
> @@ -0,0 +1,23 @@
> [...]
> +
> +local darwinMinVersion=@deploymentTarget@
> +readarray -t -d . darwinMinVersion <<< "$darwinMinVersion"
> +
> +currentDeploymentTarget=$(printf "%02d%02d%02d" ${currentDeploymentTarget[0]-0} ${currentDeploymentTarget[1]-0} ${currentDeploymentTarget[2]-0})
> +darwinMinVersion=$(printf "%02d%02d%02d" ${darwinMinVersion[0]-0} ${darwinMinVersion[1]-0} ${darwinMinVersion[2]-0})
> +
> +if [ "$darwinMinVersion" -gt "$currentDeploymentTarget" ]; then

Triggers https://www.shellcheck.net/wiki/SC2128 because of the above.
