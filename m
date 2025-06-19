From: "DynamicGoose" <DynamicGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] illuminanced: init at 1.0.2
Date: Thu, 19 Jun 2025 09:24:00 +0000
Message-ID: <416655.rc2156555875@nixpkgs.nixlore.dev>
In-Reply-To: <416655.rc2154382926@nixpkgs.nixlore.dev>
References: <416655@nixpkgs.nixlore.dev> <416655.rc2154382926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416655#discussion_r2156555875
X-GitHub-Login: DynamicGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/illuminanced/package.nix b/pkgs/by-name/il/illuminanced/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    substituteInPlace src/main.rs \
> +      --replace-fail /usr/local/etc/illuminanced.toml $out/usr/local/etc/illuminanced.toml
> +  '';
> +
> +  postInstall = ''
> +    install -Dm0644 illuminanced.toml $out/usr/local/etc/illuminanced.toml
> +  '';
> +

This is not possible with the package, because even though `-v`/`--version` args are being parsed, there's no implementation for them.
I had a look at the code, which confirmed this, because I at first thought that I broke something.
