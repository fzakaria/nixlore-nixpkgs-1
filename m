From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-init: init at v1.3.0
Date: Fri, 15 Nov 2024 16:00:35 +0000
Message-ID: <356191.rc1844103938@nixpkgs.nixlore.dev>
In-Reply-To: <356191.patch.8acdab9b3579@nixpkgs.nixlore.dev>
References: <356191@nixpkgs.nixlore.dev> <356191.patch.8acdab9b3579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356191#discussion_r1844103938
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-init/package.nix b/pkgs/by-name/do/docker-init/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p $out/{bin,libexec/docker/cli-plugins}
> +
> +    cp usr/lib/docker/cli-plugins/docker-init $out/libexec/docker/cli-plugins
> +    ln -s $out/libexec/docker/cli-plugins/docker-init $out/bin/docker-init
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

`with lib` has been deprecated #208242
