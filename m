From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add maintainer activity script
Date: Tue, 11 Mar 2025 22:56:29 +0000
Message-ID: <389099.rc1990235659@nixpkgs.nixlore.dev>
In-Reply-To: <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
References: <389099@nixpkgs.nixlore.dev> <389099.patch.b6e9aad23686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389099#discussion_r1990235659
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs b/maintainers/scripts/inactive-maintainers/get-maintainer-activity.mjs
> @@ -0,0 +1,104 @@
> [...]
> +            .filter(value => value != null)
> +            .reduce((prev, current) => prev && Date.parse(prev.date) > Date.parse(current.date) ? prev : current);
> +        return lastActivity;
> +    } catch (error) {
> +        if ((await fetch(`https://api.github.com/users/${githubUsername}`)).status == 404) {
> +            return "account-deleted";
> +        }
> +        await new Promise(resolve => setTimeout(resolve, 1000));

Shouldn't we have a specific check for rate-limit?
