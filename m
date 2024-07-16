From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Tue, 16 Jul 2024 07:38:13 +0000
Message-ID: <325779.rc1678907616@nixpkgs.nixlore.dev>
In-Reply-To: <325779.rc1678691032@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.rc1678691032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1678907616
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    substituteInPlace wcurl \
> +      --replace-fail '"curl "' '"${curl}/bin/curl "'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D wcurl -t $out/bin

Thank you, calling the tests worked fine. Hopefully I put everything in the correct order - I made nix-hammer stop complaining about it, at least.
