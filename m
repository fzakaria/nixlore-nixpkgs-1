From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove rec when using finalAttrs
Date: Fri, 06 Jun 2025 12:36:59 +0000
Message-ID: <414239.rc2132118398@nixpkgs.nixlore.dev>
In-Reply-To: <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
References: <414239@nixpkgs.nixlore.dev> <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414239#discussion_r2132118398
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/has/package.nix b/pkgs/by-name/ha/has/package.nix
> @@ -4,27 +4,28 @@
> [...]
> -    install -Dm0555 ${pname} -t $out/bin
> +    install -Dm0555 has -t $out/bin
>      runHook postInstall
>    '';
>  
>    meta = with lib; {
>      homepage = "https://github.com/kdabir/has";
> +    changelog = "https://github.com/kdabir/has/releases/tag/${finalAttrs.src.tag}";

Unrelated changes like this, your maintainers changes, or removing unused inputs should go into different commits or different PRs — it's hard enough to review a treewide when it's limited to changing one thing.
