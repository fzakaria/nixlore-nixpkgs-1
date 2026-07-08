From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kagent: init at 0.2.2
Date: Wed, 08 Jul 2026 10:38:46 +0000
Message-ID: <402856.rc3543229464@nixpkgs.nixlore.dev>
In-Reply-To: <402856.patch.76bd1f21bc50@nixpkgs.nixlore.dev>
References: <402856@nixpkgs.nixlore.dev> <402856.patch.76bd1f21bc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402856#discussion_r3543229464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kagent/package.nix b/pkgs/by-name/ka/kagent/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "cli/cmd/kagent"
> +  ];
> +
> +  env.CGO_ENABLED = 0;
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/kagent-dev/kagent/go/cli/internal/cli.Version=${finalAttrs.version}"

```suggestion
    "-X github.com/kagent-dev/kagent/go/core/internal/version.Version=${finalAttrs.version}"
```
For the latest version
