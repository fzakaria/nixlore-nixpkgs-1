From: "heyimnova" <heyimnova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Mon, 29 Jul 2024 00:00:19 +0000
Message-ID: <323381.rc1694378379@nixpkgs.nixlore.dev>
In-Reply-To: <323381.patch.671664343de6@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.patch.671664343de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1694378379
X-GitHub-Login: heyimnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -1,67 +1,60 @@
> [...]
> +  gitHashes = {
> +    window_size = "sha256-XelNtp7tpZ91QCEcvewVphNUtgQX7xrp5QP0oFo6DgM=";
> +  };
>  
> -    runHook postInstall
> -  '';
> +  # These things are added to LD_LIBRARY_PATH, but not PATH
> +  runtimeDependencies = [ quickemu ];

I don't think quickemu needs to be included here, it builds and works without it being here when it's already included in runtimeBinDependencies.
