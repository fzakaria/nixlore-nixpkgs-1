From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-schema-catalog-rs: init at 0.1.1
Date: Thu, 22 May 2025 14:29:46 +0000
Message-ID: <409475.rc2102715142@nixpkgs.nixlore.dev>
In-Reply-To: <409475.rc2100715891@nixpkgs.nixlore.dev>
References: <409475@nixpkgs.nixlore.dev> <409475.rc2100715891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409475#discussion_r2102715142
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-schema-catalog-rs/package.nix b/pkgs/by-name/js/json-schema-catalog-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchCrate {
> +    version = finalAttrs.version;
> +    pname = "json-schema-catalog-rs";
> +    hash = "sha256-Z8LiVL72nfgveR0DKW0PWzN0IbV+cXHNAXW+trgXNIc=";
> +  };
> +
> +  cargoHash = "sha256-tMeRAFe4j7UnVojYsxVecRvyOnzytf7I7Qfp2al7WH4=";
> +

You'll need
```
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/json-schema-catalog";
  versionCheckProgramArg = "--version";
```
