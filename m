From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-buildpackage: init at 0.9.37
Date: Fri, 04 Jul 2025 13:42:57 +0000
Message-ID: <381474.rc2185411982@nixpkgs.nixlore.dev>
In-Reply-To: <381474.patch.a41b6d921338@nixpkgs.nixlore.dev>
References: <381474@nixpkgs.nixlore.dev> <381474.patch.a41b6d921338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381474#discussion_r2185411982
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    rpm
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  preCheck = ''
> +    git config --global user.email "you@example.com"
> +    git config --global user.name "Your Name"
> +  '';

Replace with `gitSetupHook` (https://github.com/NixOS/nixpkgs/pull/402320)
