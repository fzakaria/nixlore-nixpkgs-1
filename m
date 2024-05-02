From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Thu, 02 May 2024 13:00:34 +0000
Message-ID: <306307.rc1587598717@nixpkgs.nixlore.dev>
In-Reply-To: <306307.patch.adfc87780db6@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev> <306307.patch.adfc87780db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1587598717
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -81,12 +81,16 @@ A common usage of the `version` attribute is to specify `version = "v${version}"
> [...]
> +    parameter = "-V";
>      version = "leetcode ${version}";
>    };
>  }
>  ```
>  
> +By default, the executable name is derived from the package's `meta.mainProgram` or, failing that, `pname` or `name`. It can be explicitly declared using the `executable` parameter.
> +The command ran to test the version can be fully customised via the `command` parameter. This voids the effect of `executable` and `parameter`.

```suggestion
The command ran to test the version can be fully customised via the `command` parameter, which is incompatible with `executable` and `parameter`.
```
Silently ignoring incompatible parameters will likely cause more confusion and bugs than rejecting invalid inputs.  I wrote an example implementation of the check [above](https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1587594927).  :)
