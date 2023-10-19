From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] themix-gui: init at 1.15.1
Date: Thu, 19 Oct 2023 11:42:31 +0000
Message-ID: <261960.rc1365373898@nixpkgs.nixlore.dev>
In-Reply-To: <261960.rc1365027896@nixpkgs.nixlore.dev>
References: <261960@nixpkgs.nixlore.dev> <261960.rc1365027896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261960#discussion_r1365373898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/themix-gui/package.nix b/pkgs/by-name/th/themix-gui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +let
> +  py = python3.withPackages (p: [
> +    p.pygobject3
> +  ]);
> +in
> +stdenv.mkDerivation rec {

Yeah everyone has their own opinion on this one. It's less relevant here as it's only used for the fetcher and not in the actual build, i.e. fetcher has to be overridden regardless if you want to override version. However, using `finalAttrs` introduces an eval time penalty that many argue is not worth it if you have to override it anyway.
