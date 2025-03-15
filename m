From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 15 Mar 2025 01:31:32 +0000
Message-ID: <372911.rc1996488854@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1996488854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    # Ran by go-generate, but breaks build in nix
> +    # As it tries to download "golang.org/x/exp/slices"
> +    # go run "../../build/go-generate/updateProtectedUrls.go"
> +    go run "../../build/go-generate/buildWasm.go"
> +    # Must specify go root to import wasm_exec.js
> +    GOROOT="$(go env GOROOT)" go run "../../build/go-generate/copyStaticFiles.go"
> +    # Return to toplevel before build
> +    cd ../..

```suggestion
    cd ./cmd/gokapi/
    go run ../../build/go-generate/updateVersionNumbers.go
    # Tries to download "golang.org/x/exp/slices"
    # go run ../../build/go-generate/updateProtectedUrls.go
    go run ../../build/go-generate/buildWasm.go
    # Must be specify go root to import wasm_exec.js
    GOROOT="$(go env GOROOT)" go run "../../build/go-generate/copyStaticFiles.go"
    cd ../..
```
