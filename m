From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Sun, 19 Jan 2025 09:10:09 +0000
Message-ID: <374921.rc1921506723@nixpkgs.nixlore.dev>
In-Reply-To: <374921.patch.8ed4f7b5a62b@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev> <374921.patch.8ed4f7b5a62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#discussion_r1921506723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -28,6 +28,12 @@
>        - any-glob-to-any-file:
>          - .github/**/*
>          - ci/**/*
> +"backport: release-24.11":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - .github/**/*

We have not backported changes to the issue templates etc. and I don't think we need to.

How about limiting this to `.github/workflows`?

There's still some changes that we haven't backported on purpose, i.e. to the `periodic-merge-...`  workflows. But changes should not happen too often there, so that's fine.
