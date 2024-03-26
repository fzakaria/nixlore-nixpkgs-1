From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousecape: init at 1813
Date: Tue, 26 Mar 2024 10:25:01 +0000
Message-ID: <299032.rc1538956619@nixpkgs.nixlore.dev>
In-Reply-To: <299032.rc1538793280@nixpkgs.nixlore.dev>
References: <299032@nixpkgs.nixlore.dev> <299032.rc1538793280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299032#discussion_r1538956619
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mousecape/default.nix b/pkgs/os-specific/darwin/mousecape/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Mousecape.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

I'm looking at https://github.com/DontEatOreo/nixpkgs/blob/91f212d4699be23336ec13f738227b6dbfa6f802/pkgs/os-specific/darwin/apparency/default.nix#L35 and I see that it's using `appy` (even though the name of the program is `Apparency.app`), and I see it's derived from here.

![image](https://github.com/NixOS/nixpkgs/assets/57304299/b320d358-8ad9-4759-95dd-00ae6ea79941)

There is no way to use Mousecape through the terminal, so I'm not too sure what the `mainProgram` should be here. Maybe `Mousecape.app`?
