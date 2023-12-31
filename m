From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 12:25:15 +0000
Message-ID: <276997.rc1438875828@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1438867253@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1438867253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438875828
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    chmod +x bin/maltego
> +    cp -aR . "$out/share/maltego/"

It seems weird but if I try to delete `bin/maltego` after `makeWrapper bin/maltego $out/bin/${finalAttrs.meta.mainProgram} ...`, the binary `result/bin/maltego` does not run.
