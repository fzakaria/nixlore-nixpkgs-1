From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Sun, 10 Aug 2025 17:53:55 +0000
Message-ID: <402608.rc2265379914@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2265379914
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://pypi.org/project/pycryptotools/#history";
> +    description = "Pycryptotools, Python library for Crypto coins signatures and transactions";
> +    homepage = "https://pypi.org/project/pycryptotools/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ eymeric ];
> +  };

Lets keep `with lib;` on small expression, to avoid its caveats
```suggestion
  meta = {
    changelog = "https://pypi.org/project/pycryptotools/#history";
    description = "Pycryptotools, Python library for Crypto coins signatures and transactions";
    homepage = "https://pypi.org/project/pycryptotools/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ eymeric ];
  };
```
