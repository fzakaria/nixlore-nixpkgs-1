From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add maintainer activity script
Date: Tue, 11 Mar 2025 21:44:05 +0000
Message-ID: <389099.rc1990166955@nixpkgs.nixlore.dev>
In-Reply-To: <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
References: <389099@nixpkgs.nixlore.dev> <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389099#discussion_r1990166955
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs b/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs
> @@ -0,0 +1,104 @@
> [...]
> +*/
> +const maintainers = Object.entries(JSON.parse(await $`nix-instantiate --json --strict --eval "${__dirname}/../../maintainer-list.nix"`))
> +    .map(([name, value]) => ({ name, github: value.github }));
> +
> +function parse(value) {
> +    if (value === "") {
> +        return null;
> +    } else {

The else is useless here.
