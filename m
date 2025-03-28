From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/importNpmLock.buildNodeModules: Add note regarding package-lock-only
Date: Fri, 28 Mar 2025 08:08:19 +0000
Message-ID: <393699.rc2018109451@nixpkgs.nixlore.dev>
In-Reply-To: <393699.patch.6900384c1bd2@nixpkgs.nixlore.dev>
References: <393699@nixpkgs.nixlore.dev> <393699.patch.6900384c1bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393699#discussion_r2018109451
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -369,6 +369,12 @@ pkgs.mkShell {
>  ```
>  will create a development shell where a `node_modules` directory is created & packages symlinked to the Nix store when activated.
>  
> +:::{.note}
> +Commands like `npm install` & `npm add` that writes packages & executables needs to be used with `--package-lock-only`.

```suggestion
Commands like `npm install` & `npm add` that writes packages & executables needs to be used with `--package-lock-only`.

This means `npm` installs dependencies by writing into `package-lock.json` without modifying the `node_modules` folder. Installation happens through reloading the devShell.
This might be best practice since it gives the `nix shell` virtually exclusive ownership over your `node_modules` folder.
```
