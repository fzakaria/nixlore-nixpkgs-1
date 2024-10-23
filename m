From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 01:26:21 +0000
Message-ID: <350395.rc1811630472@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1811604205@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1811604205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811630472
X-GitHub-Login: reckenrode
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

I’ll be changing it to the following:

> Add the highest supported SDK and a `darwinMinVersionHook` set to the minimum version supported by the upstream package.

---

> I am not sure what the difference between the two cases is.

I’m trying to distinguish between version information like: https://doc.qt.io/qt-6/macos.html#supported-versions and https://github.com/libuv/libuv/blob/v1.x/SUPPORTED_PLATFORMS.md. The former specifies a range of supported versions and SDKs. The latter specifies 11.0 or later.

The assumption is the former is being careful about using availability checks (or other fallbacks) to support older versions when building with a newer SDK, but the latter may not. If you’ve verified that it is, using a newer SDK is probably safe, but there’s also no point if there’s no functionality tied to it.

The goal is to have a heuristic that maintainers (particularly non-Darwin maintainers) can follow without having to understand the finer points of how Darwin handles compatibility or their package implements it.

---

> Also a question from a clueless reader who hasn't packaged much for Darwin: do "availability checks" imply that some functionality may be missing if built with a lower SDK version? Is this the reason why the two cases are approached differently - to avoid missing out on this functionality hidden behind "availability checks"?

Availability checks are a way to weakly link symbols that may not be available at runtime. If the check passes, then the symbols can be linked and used. They are typically used to make use of newer APIs with a fallback for older platforms that may be less featureful, performant, etc.

Typically, you have to use at least the SDK with those symbols to build the application even if you are targeting an older release (because otherwise linking will fail). There are linker flags to suppress that, but it’s better to use an appropriate SDK.

The reason for being conservative about which SDK to use is that some applications check statically for symbol availability and use it unconditionally. The only way to know is to review the package’s code, so the above heuristic is provided to avoid needing to do that.
