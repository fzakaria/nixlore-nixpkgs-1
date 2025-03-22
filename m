From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proksi: init at 0.5.3
Date: Sat, 22 Mar 2025 21:57:23 +0000
Message-ID: <390012.rc2008954690@nixpkgs.nixlore.dev>
In-Reply-To: <390012.patch.2cfb2f281f9e@nixpkgs.nixlore.dev>
References: <390012@nixpkgs.nixlore.dev> <390012.patch.2cfb2f281f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390012#discussion_r2008954690
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proksi/package.nix b/pkgs/by-name/pr/proksi/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    owner = "luizfonseca";
> +    repo = "proksi";
> +    tag = "proksi-v${finalAttrs.version}";
> +    hash = "sha256-zwLF6yL/EqyBtZ+hHXLJRe2UaZyhSzotEFYlpoLXKZ4=";
> +  };
> +
> +  postPatch = ''
> +    ${lib.getExe' yq "tomlq"} -ti 'del(.bench)' crates/proksi/Cargo.toml

```suggestion
    tomlq -ti 'del(.bench)' crates/proksi/Cargo.toml
```
And add `tomlq` to `nativeBuildInputs`.
