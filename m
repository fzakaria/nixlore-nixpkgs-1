From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: add support for npm alias schema in version spec
Date: Tue, 28 Nov 2023 16:15:22 +0000
Message-ID: <267912.rc1408031450@nixpkgs.nixlore.dev>
In-Reply-To: <267912.patch.02dd7c7bb36c@nixpkgs.nixlore.dev>
References: <267912@nixpkgs.nixlore.dev> <267912.patch.02dd7c7bb36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267912#discussion_r1408031450
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs
> @@ -215,30 +215,41 @@ fn to_new_packages(
> [...]
> +            Some(UrlOrString::Url(ref url)) => Some(url.clone()),
> +            _ => None,
> +        };
>  
> -                    break;
> +        if let UrlOrString::Url(v) = &package.version {
> +            if v.scheme() == "npm" {
> +                if let Some(resolved) = &resolved {

```suggestion
                if let Some(UrlOrString::Url(ref url)) = &package.resolved {
```
