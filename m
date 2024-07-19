From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Fri, 19 Jul 2024 22:30:30 +0000
Message-ID: <326261.rc1685064312@nixpkgs.nixlore.dev>
In-Reply-To: <326261.r2189451619@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev> <326261.r2189451619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#discussion_r1685064312
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/optinix/default.nix b/pkgs/tools/misc/optinix/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      --zsh <($out/bin/optinix completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A CLI tool for searching options in Nix, written in Go, powered by the bubbletea framework for TUI.";
> +    homepage = "https://gitlab.com/hmajid2301/optinix";
> +    license = licenses.mit;
> +    mainProgram = "optinix";

* Would you be open to consider adding yourself as a maintainer?
* Is the tool linux-specific? If not please add darwin; happy to help test 🙂 
```suggestion
    maintainers = with maintainers; [ hmajid2301 ];
    mainProgram = "optinix";
    platforms = platforms.linux ++ platforms.darwin;
```
