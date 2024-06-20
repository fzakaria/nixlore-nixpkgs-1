From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poutine: add shell completions
Date: Thu, 20 Jun 2024 19:38:19 +0000
Message-ID: <321317.rc1648046083@nixpkgs.nixlore.dev>
In-Reply-To: <321317.rc1648013595@nixpkgs.nixlore.dev>
References: <321317@nixpkgs.nixlore.dev> <321317.rc1648013595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321317#discussion_r1648046083
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poutine/package.nix b/pkgs/by-name/po/poutine/package.nix
> @@ -15,13 +16,22 @@ buildGoModule rec {
> [...]
>    ldflags = [
>      "-s"
>      "-w"
>    ];
> 
> +  postInstall = ''
> +    installShellCompletion --cmd ${meta.mainProgram} \
> +      --bash <($out/bin/${meta.mainProgram} completions bash) \

This will be an error soon! https://github.com/NixOS/nixpkgs/pull/289517 Because I also messed up the same thing before :)
