From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: allow specifying `executableName` explicitly
Date: Fri, 10 Jan 2025 06:13:00 +0000
Message-ID: <371770.rc1909876675@nixpkgs.nixlore.dev>
In-Reply-To: <371770.rc1909874904@nixpkgs.nixlore.dev>
References: <371770@nixpkgs.nixlore.dev> <371770.rc1909874904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371770#discussion_r1909876675
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -12,9 +12,13 @@
> [...]
>  {
> +  pname ? throw "You must provide either `name` or `pname`",
> +  version ? throw "You must provide either `name` or `version`",
> +  name ? "${pname}-${version}",
>    runScript ? "bash",
>    nativeBuildInputs ? [ ],
>    extraInstallCommands ? "",
> +  executableName ? args.pname or name,

I don't think so. `executable` is bool-valued in places where this variable name is used.
