From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 11:52:10 +0000
Message-ID: <347194.rc1818071695@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.8be69aee9687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818071695
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -183,7 +183,57 @@ following are specific to `buildPythonPackage`:
> [...]
> +  buildPythonPackage {
> +    preFixup = ''
> +      appendToVar makeWrapperArgs --prefix PATH : "$SOME_PATH"
> +    '';
> +  }
> +  ```
> +  :::
> +

I can see what you are getting at with this docs section - essentially you are saying:
- If you need bash expansion, use a hook and `appendToVar`.

But this is overly complex, and I think the "compatibility stuff" is more confusing than helpful. Even if we keep the compatibility stuff in code, I don't think we need to document it. We should document the **right** way to do it.

You should also be saying:
- When you need spaces in your arguments, use structuredAttrs.
