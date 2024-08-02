From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Fri, 02 Aug 2024 06:24:23 +0000
Message-ID: <331587.rc1701343975@nixpkgs.nixlore.dev>
In-Reply-To: <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev> <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#discussion_r1701343975
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksniff/default.nix b/pkgs/applications/networking/cluster/ksniff/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +        ;;
> +      aarch64-darwin)
> +        cp $out/kubectl-sniff-darwin-arm64 $out/bin/kubectl-sniff
> +        ;;
> +      *)
> +        echo "Unsupported system: ${stdenv.hostPlatform.system}"
> +        exit 1
> +        ;;

Are these artifacts precompiled? If so, can we not build from source? 
Also, should we not patch these then with `autoPatchelfHook`?
