From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Sun, 19 Jan 2025 09:08:38 +0000
Message-ID: <374921.rc1921506471@nixpkgs.nixlore.dev>
In-Reply-To: <374921.patch.8ed4f7b5a62b@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev> <374921.patch.8ed4f7b5a62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#discussion_r1921506471
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -28,6 +28,12 @@
> [...]
>          - .github/**/*
>          - ci/**/*
> +"backport: release-24.11":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - .github/**/*
> +        - ci/**/*

This would trigger on ci/OWNERS as well and thus for potentially a lot of unrelated PRs.

Can we exclude that file somehow?
