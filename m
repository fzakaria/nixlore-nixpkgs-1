From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: add support for npm alias schema in version spec
Date: Tue, 28 Nov 2023 16:14:55 +0000
Message-ID: <267912.rc1408030831@nixpkgs.nixlore.dev>
In-Reply-To: <267912.patch.02dd7c7bb36c@nixpkgs.nixlore.dev>
References: <267912@nixpkgs.nixlore.dev> <267912.patch.02dd7c7bb36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267912#discussion_r1408030831
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs b/pkgs/build-support/node/fetch-npm-deps/src/parse/lock.rs
> @@ -215,30 +215,41 @@ fn to_new_packages(
> [...]
> -                        new_url.set_fragment(v.fragment());
> -
> -                        UrlOrString::Url(new_url)
> -                    };
> +        let resolved = match package.resolved {
> +            Some(UrlOrString::Url(ref url)) => Some(url.clone()),
> +            _ => None,
> +        };

```suggestion
```
