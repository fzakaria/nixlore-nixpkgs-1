From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: allow specifying `executableName` explicitly
Date: Fri, 10 Jan 2025 06:10:00 +0000
Message-ID: <371770.rc1909874904@nixpkgs.nixlore.dev>
In-Reply-To: <371770.patch.2a2c0bf46f89@nixpkgs.nixlore.dev>
References: <371770@nixpkgs.nixlore.dev> <371770.patch.2a2c0bf46f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371770#discussion_r1909874904
X-GitHub-Login: diniamo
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

We *could* consider calling this just `executable` for simplicity's sake, although it might be a little ambiguous (?).
