From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Mon, 06 Jan 2025 20:21:14 +0000
Message-ID: <347194.rc1904599630@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.4fae2f59eeb9@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.4fae2f59eeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1904599630
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -92,6 +94,16 @@
> [...]
> +
> +  - The following flags are no longer Bash-expanded before concatenated to the command:
> +    - `disabledTests` and `disabledTestPaths` for `pytestCheckHook`. (`disabledTestPaths` used to be expanded twice before concatenation.)
> +    - `setupPyBuildFlags` and `setupPyGlobalFlags` for `setuptoolsBuildHook`.
> +
> +  - `pytestFlags` and `unittestFlags` replaces `pytestFlagsArray` and `unittestFlagsArray` and become the new and conforming interface.
> +
> +  - `pytestFlagsArray` and `unittestFlagsArray` are kept for compatibility purposes. They continue to be Bash-expanded before concatenated. Such compatibility layer would get removed in future releases.

```suggestion
  - `pytestFlagsArray` and `unittestFlagsArray` are kept for compatibility purposes. They continue to be Bash-expanded before concatenated. This compatibility layer will be removed in future releases.
```
