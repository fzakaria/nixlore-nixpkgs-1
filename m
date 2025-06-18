From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] illuminanced: init at 1.0.2
Date: Wed, 18 Jun 2025 11:39:10 +0000
Message-ID: <416655.rc2154379278@nixpkgs.nixlore.dev>
In-Reply-To: <416655.patch.5e3c0b8ab39f@nixpkgs.nixlore.dev>
References: <416655@nixpkgs.nixlore.dev> <416655.patch.5e3c0b8ab39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416655#discussion_r2154379278
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/illuminanced/package.nix b/pkgs/by-name/il/illuminanced/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  preBuild = ''
> +    substituteInPlace src/main.rs \
> +      --replace-fail /usr/local/etc/illuminanced.toml $out/usr/local/etc/illuminanced.toml
> +  '';
> +
> +  postInstall = ''
> +    install -Dm0644 illuminanced.toml $out/usr/local/etc/illuminanced.toml

```suggestion
    install -Dm0644 illuminanced.toml $out/share/illuminanced/illuminanced.toml
```
