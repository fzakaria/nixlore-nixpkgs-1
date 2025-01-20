From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Mon, 20 Jan 2025 11:41:18 +0000
Message-ID: <374921.rc1922271248@nixpkgs.nixlore.dev>
In-Reply-To: <374921.patch.15b3e2d0fed9@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev> <374921.patch.15b3e2d0fed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#discussion_r1922271248
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -0,0 +1,29 @@
> [...]
> +
> +"backport: release-24.11":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - .github/workflows/*
> +        - ci/**/*
> +        - !ci/OWNERS

I think this might need quotes, because a plain `!` might indicate some special yaml syntax.

```suggestion
        - "!ci/OWNERS"
```
