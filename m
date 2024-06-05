From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: erlang_25 -> erlang_27
Date: Wed, 05 Jun 2024 01:12:26 +0000
Message-ID: <316795.rc1626799241@nixpkgs.nixlore.dev>
In-Reply-To: <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
References: <316795@nixpkgs.nixlore.dev> <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316795#discussion_r1626799241
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -37,6 +37,12 @@ in
> [...]
>        inherit wxSupport systemdSupport;
>      };
> +    erlang_27_odbc = self.interpreters.erlang_27.override { odbcSupport = true; };
> +    erlang_27_javac = self.interpreters.erlang_27.override { javacSupport = true; };
> +    erlang_27_odbc_javac = self.interpreters.erlang_27.override {
> +      javacSupport = true;
> +      odbcSupport = true;
> +    };

```suggestion
```
We are removing this at #317311
If we add it like that hydra will be building it. But it's not necessary. It's not used often.
