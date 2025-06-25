From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-lint: init at 0.3.0
Date: Wed, 25 Jun 2025 10:57:49 +0000
Message-ID: <419837.rc2166432332@nixpkgs.nixlore.dev>
In-Reply-To: <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
References: <419837@nixpkgs.nixlore.dev> <419837.patch.097ccc54f01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419837#discussion_r2166432332
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-lint/package.nix b/pkgs/by-name/pr/protoc-gen-lint/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorHash = null;
> +
> +  meta = with lib; {
> +    description = "A plug-in for Google's Protocol Buffers compiler to check .proto files for style violations";
> +    homepage = "https://github.com/ckaznocha/protoc-gen-lint";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ jherland ];
> +  };

```suggestion
  meta = {
    description = "Plug-in for Google's Protocol Buffers compiler to check .proto files for style violations";
    homepage = "https://github.com/ckaznocha/protoc-gen-lint";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jherland ];
  };
```

> Description: Not start with definite (“The”) or indefinite (“A”/“An”) article.

https://nixos.org/manual/nixpkgs/stable/#var-meta-description

Plus reduction in wide usage of `with lib;`

---

If you'd like help maintaining this package feel free to add me to the maintainers list as `jk`
:slightly_smiling_face:
