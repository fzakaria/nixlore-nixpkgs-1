From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosmee: init at 0.21.0
Date: Sat, 18 May 2024 14:03:26 +0000
Message-ID: <284789.rc1605794949@nixpkgs.nixlore.dev>
In-Reply-To: <284789.patch.666df9d6ac5e@nixpkgs.nixlore.dev>
References: <284789@nixpkgs.nixlore.dev> <284789.patch.666df9d6ac5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284789#discussion_r1605794949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-VNBz6roula/YlsYMM1kjQT3TLuQ86/MESzNNkEf/92M=";
> +  };
> +  vendorHash = null;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postPatch = ''
> +    printf ${version} > $sourceRoot/gosmee/templates/version

```suggestion
    mkdir -p $sourceRoot/gosmee/templates
    printf ${version} > $sourceRoot/gosmee/templates/version
```

```
source root is source
Running phase: patchPhase
/nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 114: source/gosmee/templates/version: No such file or directory
/nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/l759i5krlyliwbk7lr0jdg3cj4qn0rnf-gosmee-0.21.0.drv' failed with exit code 1;
```
