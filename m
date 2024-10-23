From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 09:28:29 +0000
Message-ID: <350395.rc1812329783@nixpkgs.nixlore.dev>
In-Reply-To: <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.patch.deabb1ff4d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1812329783
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,195 @@ Some common issues when packaging software for Darwin:
> [...]
> +        --replace-fail /usr/bin/xcrun xcrun
> +        # or: --replace-fail /usr/bin/xcrun '${lib.getExe' buildPackages.xcbuild "xcrun"}'
>      '';
>    }
>    ```
>  
> -  The package `xcbuild` can be used to build projects that really depend on Xcode. However, this replacement is not 100% compatible with Xcode and can occasionally cause issues.
> +- When a package indicates a minimum supported version, also called the deployment target, you can set it in your derivation using `darwinMinVersionHook`.

I think that we should mention this after the SDK versions, because anything that needs the deployment target bumping will presumably need the SDK bumping too. Overriding the SDK is more common than the deployment target, so it should be earlier. It may also be easier to lead in to a discussion of SDK version vs. deployment target if we start with the concept of multiple SDK versions.
