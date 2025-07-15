From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Tue, 15 Jul 2025 17:02:45 +0000
Message-ID: <401564.rc2208055675@nixpkgs.nixlore.dev>
In-Reply-To: <401564.rc2205891447@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.rc2205891447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r2208055675
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Hey! Thanks for the review. I've addressed all issues except this one. Apparently the `buildPythonApplication` requires a set. But using the `final` lambda this way:
```nix
 python3Packages.buildPythonApplication (final: {
...
})
```
produces a lambda function instead. Am I missing something?
