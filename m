From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Wed, 15 Jan 2025 18:34:11 +0000
Message-ID: <319150.rc1917167285@nixpkgs.nixlore.dev>
In-Reply-To: <319150.rc1917058695@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev> <319150.rc1917058695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#discussion_r1917167285
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd Skyscraper \
> +      --bash supplementary/bash-completion/Skyscraper.bash
> +  '';
> +
> +  preFixup = ''
> +    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ p7zip ]})

I marked Python scripts as executable since it's required for patchShebangs.
