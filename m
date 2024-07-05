From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: init at 2
Date: Fri, 05 Jul 2024 22:11:49 +0000
Message-ID: <318702.rc1667185894@nixpkgs.nixlore.dev>
In-Reply-To: <318702.rc1666931113@nixpkgs.nixlore.dev>
References: <318702@nixpkgs.nixlore.dev> <318702.rc1666931113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318702#discussion_r1667185894
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/debase/default.nix b/pkgs/applications/version-management/debase/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/toasterllc/debase/commit/d483c5ac016ac2ef3600e93ae4022cd9d7781c83.patch";
> +      hash = "sha256-vVQMOEiLTd46+UknZm8Y197sjyK/kTK/M+9sRX9AssY=";
> +    })
> +  ];
> +
> +  # The Makefile depends on .git/index existing. An empty file suffices.
> +  preBuild = "touch .git/index";

(I replaced this hook with another patch to the Makefile. Without `leaveDotGit` the `preBuildHook` would have needed to `mkdir .git` and `touch .git/HEAD` as well, so it's more concise to do the patch instead.)
