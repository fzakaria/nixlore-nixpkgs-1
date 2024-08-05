From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes
Date: Mon, 05 Aug 2024 11:04:01 +0000
Message-ID: <332437.rc1703944144@nixpkgs.nixlore.dev>
In-Reply-To: <332437.patch.a1318915d360@nixpkgs.nixlore.dev>
References: <332437@nixpkgs.nixlore.dev> <332437.patch.a1318915d360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332437#discussion_r1703944144
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -54,17 +65,19 @@ rec {
>      }:
>      let
>        projectName = singularity.projectName or "singularity";
> -      runAsRootFile = shellScript "run-as-root.sh" runAsRoot;
> -      runScriptFile = shellScript "run-script.sh" runScript;
> +      runAsRootFile = buildPackages.writers.writeBash "run-as-root.sh" ("set -e\n" + runAsRoot);

Nit: isn't
```
''
  set -e
  ${runAsRoot}
''
```

...more readable?
