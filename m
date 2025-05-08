From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 08 May 2025 10:40:01 +0000
Message-ID: <405187.rc2079464458@nixpkgs.nixlore.dev>
In-Reply-To: <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev> <405187.patch.6cd1df5e5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#discussion_r2079464458
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -30,12 +30,23 @@ Before adding a new package, please consider the following questions:
> [...]
> +* Is the software maintained upstream? Especially security-critical components should see regular maintenance.
>  * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
>    * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.
>  
>  If any of these questions' answer is no, then you should probably not add the package.
>  
> +Special care has to be taken with security-critical software components.
> +* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is not fit for nixpkgs

```suggestion
* Any package that immediately would need to be tagged with `meta.knownVulnerabilities` is unlikely to be fit for nixpkgs
```

We should still mark `knownVulnerabilities` that only concern exotic use cases as long as we cannot easily auto-block those usecases. For example, `curl-impersonate` is basically only useful for HTTPS fetching from Cloudflare, so unpatched e.g. SMB issues are not relevant to the real usecase, but ideally should also be marked, but do not mean the package is not useful to have while those issues are technically there.
