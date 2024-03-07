From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.nixosTest: Deprecate
Date: Thu, 07 Mar 2024 08:09:32 +0000
Message-ID: <293891.rc1515714685@nixpkgs.nixlore.dev>
In-Reply-To: <293891.patch.4e69ce4a7ac4@nixpkgs.nixlore.dev>
References: <293891@nixpkgs.nixlore.dev> <293891.patch.4e69ce4a7ac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293891#discussion_r1515714685
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -229,6 +229,12 @@ pkgs.testers.runNixOSTest ({ lib, ... }: {
> [...]
>  ## `nixosTest` {#tester-nixosTest}
>  
> +This function is deprecated in favor of [`runNixOSTest`](#tester-runNixOSTest). The reason why it's bad is that when you pass it a function, it is invoked via `callPackage`. This is somewhat incompatible with the module system and running cross-platform:
> +  - The choice of packages is ambiguous when the VM host platform is not Linux. `nixosTest` could in theory pick either:
> +    - `hostPkgs` for packages to run on the VM host
> +    - or `config.node.pkgs` for packages that run in one of the VMs
> +  - The return value of the passed function should have been a module, but `nixosTest` does not actually allow that.
> +

I think you should wrap it in a warning box to grab more attention.
Also moved each sentence to its own line.

```suggestion
:::{.warning}
This function is deprecated in favor of [`runNixOSTest`](#tester-runNixOSTest).
The reason why it's bad is that when you pass it a function, it is invoked via `callPackage`.
This is somewhat incompatible with the module system and running cross-platform:
  - The choice of packages is ambiguous when the VM host platform is not Linux.
    `nixosTest` could in theory pick either:
    - `hostPkgs` for packages to run on the VM host
    - or `config.node.pkgs` for packages that run in one of the VMs
  - The return value of the passed function should have been a module, but `nixosTest` does not actually allow that.
:::
```
