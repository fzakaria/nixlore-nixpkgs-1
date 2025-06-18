From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] illuminanced: init at 1.0.2
Date: Wed, 18 Jun 2025 11:38:57 +0000
Message-ID: <416655.rc2154378951@nixpkgs.nixlore.dev>
In-Reply-To: <416655.rc2154376356@nixpkgs.nixlore.dev>
References: <416655@nixpkgs.nixlore.dev> <416655.rc2154376356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416655#discussion_r2154378951
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/illuminanced/package.nix b/pkgs/by-name/il/illuminanced/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-ZEVma0uj9rsWB+vfUL7w3dHxI/ppBCG23TirGE+RREk=";
> +  };
> +
> +  cargoHash = "sha256-kPWoQ6rE4wBjmqQLNPY4UWJt/AOgr+eVKY0ZK7B4K1A=";
> +
> +  preBuild = ''
> +    substituteInPlace src/main.rs \
> +      --replace-fail /usr/local/etc/illuminanced.toml $out/usr/local/etc/illuminanced.toml

```suggestion
      --replace-fail /usr/local/etc/illuminanced.toml $out/share/illuminanced/illuminanced.toml
```

Use this
