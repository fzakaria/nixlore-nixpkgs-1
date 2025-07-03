From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Thu, 03 Jul 2025 20:11:00 +0000
Message-ID: <331587.rc2183673376@nixpkgs.nixlore.dev>
In-Reply-To: <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev> <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#discussion_r2183673376
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksniff/default.nix b/pkgs/applications/networking/cluster/ksniff/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +        ;;
> +      aarch64-darwin)
> +        cp $out/kubectl-sniff-darwin-arm64 $out/bin/kubectl-sniff
> +        ;;
> +      *)
> +        echo "Unsupported system: ${stdenv.hostPlatform.system}"
> +        exit 1
> +        ;;

It's better to write this piece in nix code to get an early eval warning for an unsupported platform instead.
