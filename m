From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add maintainer activity script
Date: Fri, 18 Apr 2025 16:58:25 +0000
Message-ID: <389099.rc2050872868@nixpkgs.nixlore.dev>
In-Reply-To: <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
References: <389099@nixpkgs.nixlore.dev> <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389099#discussion_r2050872868
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs b/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs
> @@ -0,0 +1,104 @@
> [...]
> +let jobs = 0;
> +
> +async function waitForJob() {
> +    while (true) {
> +        if (jobs < 4) {
> +            return;
> +        }
> +        await new Promise(resolve => setTimeout(resolve), 50);

nit: you could use https://google.github.io/zx/api#sleep
