From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next: init at 0.90.4
Date: Mon, 21 Oct 2024 14:51:37 +0000
Message-ID: <348144.rc1808980317@nixpkgs.nixlore.dev>
In-Reply-To: <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
References: <348144@nixpkgs.nixlore.dev> <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348144#discussion_r1808980317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium-next/server.nix b/pkgs/applications/office/trilium-next/server.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/share/trilium-server
> +
> +    cp -r ./* $out/share/trilium-server
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    cat > $out/bin/trilium-server <<EOF

Please use makeWrapper
