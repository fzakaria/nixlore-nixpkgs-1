From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Wed, 09 Apr 2025 12:17:12 +0000
Message-ID: <334680.rc2035243371@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.598fdec54962@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.598fdec54962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2035243371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
> @@ -12,6 +14,43 @@ into the resulting `config` set. Since this feature nullifies name
>  checking for entire option trees, it is only recommended for use in
>  submodules.
> 
> +
> +
> +Freeform records can also be used to achieve the same thing, and may be
> +preferred in many scenarios due to their improved performance when
> +compared to submodules and also the ability to declare "optional" fields.

```suggestion
A similar result can be achieved with `types.record` with a `wildcardType`. Whereas `submodule` is designed to host logic inside of it, `record` is just a data container, and that lets it implement optional fields.
```
