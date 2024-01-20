From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bullshit: init at 0-unstable-2018-05-28
Date: Sat, 20 Jan 2024 22:27:55 +0000
Message-ID: <282418.rc1460684398@nixpkgs.nixlore.dev>
In-Reply-To: <282418.patch.feec8c5a8c1a@nixpkgs.nixlore.dev>
References: <282418@nixpkgs.nixlore.dev> <282418.patch.feec8c5a8c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282418#discussion_r1460684398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bullshit/package.nix b/pkgs/by-name/bu/bullshit/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 src/bullshit -t $out/bin
> +    install -Dm444 src/bullshit_lib $out/share/wordlists/bullshit.txt
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''

Use `postPatch` instead
