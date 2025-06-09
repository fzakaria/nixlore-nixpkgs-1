From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 13:47:28 +0000
Message-ID: <415259.rc2135758521@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.5f09e16f001a@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.5f09e16f001a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2135758521
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -27,34 +32,86 @@ jobs:
> [...]
>                (await github.paginate(github.rest.issues.listLabelsOnIssue, pr))
>                .map(({ name }) => name)
> -              .filter(name => name.startsWith('10.rebuild') || name == '11.by: package-maintainer')
> +              .filter(name =>
> +                name.startsWith('10.rebuild') ||
> +                name == '11.by: package-maintainer' ||
> +                name.startsWith('12.approvals:') ||
> +                name.startsWith('12.approved-by: package-maintainer')

Nit: `11.by` and `12.approved-by` should be consistent in either using `==` or `startsWith`, since both know the entire label name.
