From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Sun, 21 Jul 2024 20:04:12 +0000
Message-ID: <310201.rc1685803884@nixpkgs.nixlore.dev>
In-Reply-To: <310201.rc1643125878@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.rc1643125878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1685803884
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,84 @@
> [...]
> +
> +    # Copying config and adding version tag before first use to avoid permission
> +    # issues if zap tries to copy config on it's own.
> +    installPhase = ''
> +      mkdir -p "$out/bin" "$out/share"
> +      cp -pR . "$out/share/${pname}/"
> +
> +      cat >> "$out/bin/${pname}" << EOF

the intent of this PR is to bring support to macos, without much change on linux code, this was already there. I think this should tackle in other PR.
