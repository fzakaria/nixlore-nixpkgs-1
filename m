From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Fri, 23 Aug 2024 13:33:57 +0000
Message-ID: <336558.rc1728988452@nixpkgs.nixlore.dev>
In-Reply-To: <336558.rc1728820755@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.rc1728820755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1728988452
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule {
> +  inherit pname version src;
> +
> +  vendorHash = null;
> +
> +  subPackages = [ "cmd/imgpkg" ];
> +
> +  CGO_ENABLED = "0";

@BenChand: whoops, that was my bad. I assumed it was an environment variable to be passed to the builder, but it looks like the Go framework handles it differently. Remove the `env.`.
