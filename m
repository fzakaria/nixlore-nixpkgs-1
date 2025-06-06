From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 23:26:38 +0000
Message-ID: <414553.rc2133071165@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.bc2d7512026c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2133071165
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libprotoident/package.nix b/pkgs/by-name/li/libprotoident/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    flex
> +  ];
> +  buildInputs = [
> +    libtrace
> +    libflowmanager
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^([0-9.-]+)$" ]; };
```
