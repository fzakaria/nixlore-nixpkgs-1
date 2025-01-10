From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 10 Jan 2025 13:21:45 +0000
Message-ID: <287852.rc1910371777@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1910371777
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,219 @@
> [...]
> +The `deploy.factor` file controls how the application is deployed and is documented in the Factor online documentation on the `deploy` facility.
> +
> +Use the `preInstall` or `postInstall` hooks to copy additional files and directories to `out/`.
> +The function itself only builds the application in `/lib/factor/` and a wrapper in `/bin/`.
> +
> +A more complex example shows how to specify runtime dependencies and additional factor vocabularies at the example of the `painter` Factor application:
> +```nix
> +{ lib, fetchFromGitHub, factorPackages, curl }:

```suggestion
{
  lib,
  fetchFromGitHub,
  factorPackages,
  curl,
}:
```
