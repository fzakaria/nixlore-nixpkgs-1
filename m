From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Mon, 03 Mar 2025 23:16:13 +0000
Message-ID: <338281.rc1978372508@nixpkgs.nixlore.dev>
In-Reply-To: <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev> <338281.patch.321281bb0c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#discussion_r1978372508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nesting/package.nix b/pkgs/by-name/ne/nesting/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      # Couldn't find a way to substitute "go list ." into "ldflags".
> +      ldflagsPackageVariablePrefix = "gitlab.com/gitlab-org/fleeting/nesting";
> +    in
> +    [
> +      "-X ${ldflagsPackageVariablePrefix}.NAME=nesting"
> +      "-X ${ldflagsPackageVariablePrefix}.VERSION=v${version}"
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.rev}"
> +    ];

```suggestion
  ldflags = [
    "-X gitlab.com/gitlab-org/fleeting/nesting.NAME=nesting"
    "-X gitlab.com/gitlab-org/fleeting/nesting.VERSION=v${version}"
    "-X gitlab.com/gitlab-org/fleeting/nesting.REVISION=${src.rev}"
  ];
```
