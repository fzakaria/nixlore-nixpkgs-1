From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.3
Date: Fri, 13 Dec 2024 20:47:51 +0000
Message-ID: <354366.rc1884526287@nixpkgs.nixlore.dev>
In-Reply-To: <354366.rc1883559301@nixpkgs.nixlore.dev>
References: <354366@nixpkgs.nixlore.dev> <354366.rc1883559301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354366#discussion_r1884526287
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "-w"
> +    "-X github.com/openbao/openbao/version.GitCommit=${src.rev}"
> +    "-X github.com/openbao/openbao/version.fullVersion=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/openbao $out/bin/bao
> +  '';

```
evaluation warning: `buildFlags`/`buildFlagsArray` are deprecated and will be removed in the 24.11 release. Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`
```

If I try to add it to `ldflags` instead then I get errors that it can't find `a.out`.
