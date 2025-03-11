From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add maintainer activity script
Date: Tue, 11 Mar 2025 22:57:34 +0000
Message-ID: <389099.rc1990237513@nixpkgs.nixlore.dev>
In-Reply-To: <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
References: <389099@nixpkgs.nixlore.dev> <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389099#discussion_r1990237513
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs b/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs
> @@ -0,0 +1,104 @@
> [...]
> +async function getCommitActivity(githubUsername) {
> +    try {
> +        return await $`gh api "repos/NixOS/nixpkgs/commits?author=${githubUsername}&per_page=1"\
> +            --jq ".[] | { "date": .commit.author.date, "url": .html_url }"`.then(value => parse(value.stdout));
> +    } catch (error) {
> +        return null;
> +    }
> +}

Theses 3 functions are quite similar, any way to factor the redundant logic?
