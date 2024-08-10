From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-ce: init at 7.0.12
Date: Sat, 10 Aug 2024 08:42:52 +0000
Message-ID: <333623.rc1712606855@nixpkgs.nixlore.dev>
In-Reply-To: <333623.patch.d3f223477513@nixpkgs.nixlore.dev>
References: <333623@nixpkgs.nixlore.dev> <333623.patch.d3f223477513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333623#discussion_r1712606855
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm 755 bin/mongod $out/bin/mongod
> +    install -Dm 755 bin/mongos $out/bin/mongos
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru = {
    updateScript = nix-update-script;
  };

```
