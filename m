From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 01:52:09 +0000
Message-ID: <319818.rc1641593074@nixpkgs.nixlore.dev>
In-Reply-To: <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641593074
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/{bash-completion/completions,zsh/site-functions}
> +    $out/bin/clever --bash-autocomplete-script $out/bin/clever > $out/share/bash-completion/completions/clever
> +    $out/bin/clever --zsh-autocomplete-script $out/bin/clever > $out/share/zsh/site-functions/_clever
> +  '';
> +
> +  meta = with lib; {

`meta.mainProgram` not set. Should be the name of main executable, `clever` in this case
