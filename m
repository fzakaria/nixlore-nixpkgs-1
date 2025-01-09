From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Thu, 09 Jan 2025 10:48:24 +0000
Message-ID: <347194.rc1908538292@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1904612195@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1904612195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1908538292
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -142,6 +142,8 @@
>  
>  - `python3Packages.conda` now uses `__structuredAttrs = true`.
>  
> +- `python3Packages.tensorflow` now uses `__structuredAttrs = true`.
> +

> `tensorflow` points at the binary package now, but might point at the source-based one by release.

Thank you for telling me that!

> Might be better to pick another test package.

The source-built TensorFlow package is the only package in Nixpkgs that would need to change the `setupPy*Flags` specification after migrating to structured attributes. I could also drop the change if such a big-parallel package is unsuitable for a test package.
