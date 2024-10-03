From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:16:39 +0000
Message-ID: <346043.rc1786795974@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786062675@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786062675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786795974
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/darwin-min-version-hook/setup-hook.sh b/pkgs/os-specific/darwin/darwin-min-version-hook/setup-hook.sh
> @@ -0,0 +1,23 @@
> [...]
> +local currentDeploymentTarget
> +readarray -t -d . currentDeploymentTarget <<< "${!darwinMinVersionVar-0.0.0}"
> +
> +local darwinMinVersion=@deploymentTarget@
> +readarray -t -d . darwinMinVersion <<< "$darwinMinVersion"
> +
> +currentDeploymentTarget=$(printf "%02d%02d%02d" ${currentDeploymentTarget[0]-0} ${currentDeploymentTarget[1]-0} ${currentDeploymentTarget[2]-0})
> +darwinMinVersion=$(printf "%02d%02d%02d" ${darwinMinVersion[0]-0} ${darwinMinVersion[1]-0} ${darwinMinVersion[2]-0})

I can quote the array references, but what would be the preferred approach for the other issue? Assign to `darwinMinVersionArr` and leave `darwinMinVersion` a string?
