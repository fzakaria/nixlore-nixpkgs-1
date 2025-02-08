From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 08 Feb 2025 15:09:54 +0000
Message-ID: <380005.rc1947841625@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947841625
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -176,6 +176,10 @@
>    instead of the python tester launcher. You can still refer to the python
>    launcher via `python3Packages.toPythonApplication python3Packages.playwright`
>  
> +- Using `==` or `!=` to compare elaborated platform attrsets, such as `stdenv.hostPlatform` and `stdenv.buildPlatform`, is no longer supported and may produce a warning. In a future version, this warning will be replaced with an error. Instead, you should use the `canExecute`, `equals`, or `notEquals` functions included with platform attrsets or use `lib.systems.equals`.
> +
> +  - E.g. replace `hostPlatform == buildPlatform` with `buildPlatform.canExecute hostPlatform`.

Added a release note to the "Backward Incompatibilities" section.

Alternative wording suggestions welcome :upside_down_face:
