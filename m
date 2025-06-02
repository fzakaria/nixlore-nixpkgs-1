From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Mon, 02 Jun 2025 20:55:39 +0000
Message-ID: <413357.rc2122138417@nixpkgs.nixlore.dev>
In-Reply-To: <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.patch.b33e2df22a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2122138417
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    owner = "nozwock";
> +    repo = "packet";
> +    rev = version;
> +    hash = "sha256-Bk2J38NNrfixkYMveNQb9KkNG/pF3V9LgD1YGgmxg1c=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;

I could use the lockfile from upstream without problems. Or do you have a reason to vendor an own?

```suggestion
    lockFile = "${src}/Cargo.lock";
```
