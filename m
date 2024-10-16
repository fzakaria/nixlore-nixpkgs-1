From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 08:07:26 +0000
Message-ID: <348717.rc1802572923@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802572923
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X \"github.com/alist-org/alist/v3/internal/conf.GitAuthor=Xhofe <i@nn.ci>\""
> +    # time should not be used as the input for nix, use "Nix" as a placeholder instead.
> +    "-X github.com/alist-org/alist/v3/internal/conf.BuiltAt=Nix"
> +    "-X github.com/alist-org/alist/v3/internal/conf.GoVersion=${go.version}"
> +    "-X github.com/alist-org/alist/v3/internal/conf.GitCommit=${version}"

```suggestion
    "-X github.com/alist-org/alist/v3/internal/conf.GitCommit=${src.rev}"
```

IMO, `src.rev` is slightly better than `version`.

There are also [examples][1] using the commit hash.

[1]: https://github.com/NixOS/nixpkgs/blob/e08d91122e2a42091232238db136fc3c12112613/pkgs/tools/admin/bom/default.nix#L41
