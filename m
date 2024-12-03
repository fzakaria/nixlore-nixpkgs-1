From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add Nixpkgs lib-tests workflow
Date: Tue, 03 Dec 2024 14:17:01 +0000
Message-ID: <361447.rc1867805328@nixpkgs.nixlore.dev>
In-Reply-To: <361447.rc1867786011@nixpkgs.nixlore.dev>
References: <361447@nixpkgs.nixlore.dev> <361447.rc1867786011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361447#discussion_r1867805328
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
> @@ -0,0 +1,27 @@
> [...]
> +
> +permissions:
> +  contents: read
> +
> +on:
> +  pull_request_target:
> +    branches-ignore:
> +      - 'staging'

Yep, we need to use `**`:

```suggestion
      - 'staging'
      - 'staging-**'
```

Though, I guess we should let it build on `staging-next` branches, since it is supposed to be a bugfix branch for hydra.
