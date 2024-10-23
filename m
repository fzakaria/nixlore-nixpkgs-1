From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 09:29:24 +0000
Message-ID: <350395.rc1812331575@nixpkgs.nixlore.dev>
In-Reply-To: <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1812331575
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,195 @@ Some common issues when packaging software for Darwin:
> [...]
>      '';
>    }
>    ```
>  
> -  The package `xcbuild` can be used to build projects that really depend on Xcode. However, this replacement is not 100% compatible with Xcode and can occasionally cause issues.
> +- When a package indicates a minimum supported version, also called the deployment target, you can set it in your derivation using `darwinMinVersionHook`.
> +
> +  The deployment target controls how Darwin handles availability and access to some APIs. In most cases, if a deployment target is newer than the first availability of an API, that API will be linked directly. Otherwise, the API will be weakly linked and checked at runtime. On aarch64-darwin, the minimum version cannot be lower than 11.0. If a lower version is set, 11.0 will be used instead.

Probably instead of mentioning `aarch64-darwin` here we should just say that the highest deployment target wins and that the default is the Nixpkgs baseline for the platform. Putting SDK documentation first means that we could just say it works like SDKs here.
