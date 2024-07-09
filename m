From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Tue, 09 Jul 2024 23:22:06 +0000
Message-ID: <324124.rc1671346978@nixpkgs.nixlore.dev>
In-Reply-To: <324124.patch.3f04cf3fd140@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev> <324124.patch.3f04cf3fd140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#discussion_r1671346978
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -193,6 +193,10 @@
>  
>  - The `stackclashprotection` hardening flag has been added, though disabled by default.
>  
> +- `buildPythonPackage` and `buildPythonApplication` now take `doCheck`-related attributes (`doInstallCheck`, `installCheckPhase`, `installCheckInputs`, `nativeInstallCheckInputs`) directly, which precedes the old approach of specifying them via the `check`-related arguments (`doCheck`, `checkPhase`, `checkInputs`, `nativeCheckInputs`).
> +
> +    Existing Python packages and applications will stay unchanged as long as they don't specify `doCheck` and `doInstallCheck` differently. Such specification is irrelevent both before and after this change, but the effect would be different.

```suggestion
- The `buildPythonPackage` and `buildPythonApplication` functions now consume the `installCheckPhase` attributes (`doInstallCheck`, `installCheckPhase`, `installCheckInputs`, `nativeInstallCheckInputs`) directly. `checkPhase` attributes (`doCheck`, `checkPhase`, `checkInputs`, `nativeCheckInputs`) have been aliases to their `installCheckPhase` counterparts since at least 2016 and their usage is now deprecated.
```
