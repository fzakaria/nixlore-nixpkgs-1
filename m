From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 08:08:02 +0000
Message-ID: <272380.rc1660097550@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2149976265@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2149976265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660097550
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,148 @@
> [...]
> +    [[ "$i" -eq 20 ]] && (echo "Failed to start mitm-cache" && exit 1)
> +    sleep 0.5
> +  done
> +  trap "kill '$MITM_CACHE_PID'" SIGINT SIGTERM ERR EXIT
> +  export MITM_CACHE_CERT_DIR="$PWD"
> +  export MITM_CACHE_CA="$MITM_CACHE_CERT_DIR/ca.cer"
> +  popd
> +  useBwrap="''${USE_NSJAIL:-${toString useBwrap}}"

```suggestion
  useBwrap="''${USE_BWRAP:-${toString useBwrap}}"
```
