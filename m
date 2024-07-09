From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Tue, 09 Jul 2024 13:32:21 +0000
Message-ID: <325779.rc1670540082@nixpkgs.nixlore.dev>
In-Reply-To: <325779.rc1670521010@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.rc1670521010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1670540082
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D wcurl $out/bin/wcurl

Why 755? I can see this is done elsewhere, but the 7 seems strange, as the permissions shouldn't be rwx.
