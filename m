From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 00:47:00 +0000
Message-ID: <350395.rc1811606289@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1811604205@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1811604205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811606289
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +  }
> +  ```
> +
> +- You should rely on the default SDK when possible. If a package specifies a required SDK version, use that version (e.g., libuv requires 11.0, so it should use `apple-sdk_11`). When a package supports multiple SDKs, determine which SDK package to use based on the following rules of thumb:
> +
> +  - If a package supports multiple SDK versions, use the lowest supported SDK version by the package (but no lower than the default SDK). That ensures maximal platform compatibility for the package.
> +
> +  - If a package specifies a range of supported SDK versions _and_ a minimum supported version, assume the package is using availability checks to support the indicated minimum version.Add latest supported SDK package and a `darwinMinVersionHook` set to the minimum supported by the upstream package.

I am not sure what the difference between the two cases is. One "supports multiple versions", the other "specifies a range of supported versions and a minimum supported version". Doesn't the former case imply that one of the "multiple versions" is "minimum" (lowest)?

---

Also a question from a clueless reader who hasn't packaged much for Darwin: do "availability checks" imply that some functionality may be missing if built with a lower SDK version? Is this the reason why the two cases are approached differently - to avoid missing out on this functionality hidden behind "availability checks"?
