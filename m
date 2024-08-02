From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Fri, 02 Aug 2024 11:21:04 +0000
Message-ID: <323381.rc1701716327@nixpkgs.nixlore.dev>
In-Reply-To: <323381.rc1694378379@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.rc1694378379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1701716327
X-GitHub-Login: flexiondotorg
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

Rebased and made the requested change to include `quickemu` in the `runtimeBinDependencies`.
