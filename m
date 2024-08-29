From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgen: init at 0-unstable-2023-07-02
Date: Thu, 29 Aug 2024 02:38:20 +0000
Message-ID: <313991.rc1735493698@nixpkgs.nixlore.dev>
In-Reply-To: <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev> <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991#discussion_r1735493698
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgen/package.nix b/pkgs/by-name/xg/xgen/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A XSD to Go/C/Java/Rust/TypeScript code generator";
> +    homepage = "https://github.com/xuri/xgen";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ imalsogreg ];
> +    mainProgram = "xgen";
> +  };

```suggestion
  meta = {
    description = "A XSD to Go/C/Java/Rust/TypeScript code generator";
    homepage = "https://github.com/xuri/xgen";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ imalsogreg ];
    mainProgram = "xgen";
  };
```

`meta = with lib; {` is discouraged.
