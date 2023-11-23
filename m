From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: add shell completions
Date: Thu, 23 Nov 2023 15:55:39 +0000
Message-ID: <268059.rc1403554084@nixpkgs.nixlore.dev>
In-Reply-To: <268059.rc1400335981@nixpkgs.nixlore.dev>
References: <268059@nixpkgs.nixlore.dev> <268059.rc1400335981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268059#discussion_r1403554084
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -29,9 +32,22 @@ buildGoModule rec {
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    # Tests require network access
>    doCheck = false;
>  
> +  postInstall =
> +    let
> +      trivy = if stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform then "\"$out\"" else buildPackages.trivy;

Done. I used stdenvNoCC since I thought we don't need a C compiler here, hence use the "smaller" package. I guess that dosen't matter in the end?
