From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:54:23 +0000
Message-ID: <347194.rc1818072075@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818072075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -542,6 +592,36 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
> [...]
> +:::
> +
> +::: {.note}
> +For compatibility purposes, `pytestCheckHook` and `unittestCheckHook` converts `pytestFlagsArray` and `unittestFlagsArray` attributes transparently to Bash arrays even when `__structuredAttrs = false`.
> +
> +To avoid surprising behaviour, use such attribute only when `__structuredAttrs = true`, and specify them in the pre- and post-phases in case structured attributes are not supported.
> +:::
> +

```suggestion
```

As written in the other comment, I don't think we should explain the compatibility things here.

I only read this section (hooks) after the `makeWrapperArgs` part - this one is so much better and easier to understand. It focuses exactly on the right things.
