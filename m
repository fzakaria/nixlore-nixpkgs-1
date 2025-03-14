From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyphernetes: init at v0.17.0
Date: Fri, 14 Mar 2025 23:05:57 +0000
Message-ID: <369554.rc1996405808@nixpkgs.nixlore.dev>
In-Reply-To: <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev> <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554#discussion_r1996405808
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +in
> +buildGoModule {
> +  inherit pname version src;
> +  vendorHash = "sha256-QthLrLhi+hWngtc11nyFPU63exHZ0mh3IWWa8YHXFPA=";
> +  subPackages = [ "cmd/cyphernetes" ];
> +  doCheck = false; # Tests need a kubeconfig with an active context configured
> +  preBuild = ''
> +    cp -r ${cyphernetes-web-ui} cmd/cyphernetes/web/

Is this being used? I don't see a difference in the binary size when I include this and exclude this (and that binary is the only file produced).

When running `cyphernetes web` it needs a `KUBERNETES_MASTER` environment variable, I'm not familiar with kubernetes, is there a simple way to get it running only locally?
