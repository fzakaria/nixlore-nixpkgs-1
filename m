From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Mon, 09 Dec 2024 22:19:33 +0000
Message-ID: <363649.rc1876843760@nixpkgs.nixlore.dev>
In-Reply-To: <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1876843760
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -3,65 +3,71 @@
> [...]
> -      --bash <($out/bin/himalaya completion bash) \
> -      --fish <($out/bin/himalaya completion fish) \
> -      --zsh <($out/bin/himalaya completion zsh)
> +    installShellCompletion "$out"/share/completions/himalaya.{bash,fish,zsh}
>    '';
> 
> -  meta = with lib; {
> +  meta = rec {

Nit, but I don't think most would consider the use of `rec` in meta good practice
