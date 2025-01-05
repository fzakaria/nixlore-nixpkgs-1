From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipo-go: init at 0.9.3
Date: Sun, 05 Jan 2025 11:23:09 +0000
Message-ID: <368367.rc1903249616@nixpkgs.nixlore.dev>
In-Reply-To: <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev> <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367#discussion_r1903249616
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +  vendorHash = "sha256-7M6CRxJd4fgYQLJDkNa3ds3f7jOp3dyloOZtwMtCBQk=";
> +
> +  nativeBuildInputs = [ ast-grep ];
> +
> +  postPatch = ''
> +    # Remove the test case that is not compatible with nix-build
> +    ast-grep run --pattern 'func TestLipo_ArchsToLocalFiles($$$) { $$$ }' --rewrite "" pkg/lipo/archs_test.go

```suggestion
    ast-grep run \
      --pattern 'func TestLipo_ArchsToLocalFiles($$$) { $$$ }' \
      --rewrite "" \
      pkg/lipo/archs_test.go
```
Purely subjective and cosmetic suggestion. Feel free to ignore and mark as resolved.
