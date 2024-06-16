From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 17:43:24 +0000
Message-ID: <319818.rc1641929635@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1641591583@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1641591583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641929635
X-GitHub-Login: florian-sanders-cc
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

No worries, I'll change that.

Thanks for the explanation, I should have checked it before submitting the PR :+1:
