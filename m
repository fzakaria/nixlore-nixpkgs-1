From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:09:10 +0000
Message-ID: <269452.rc1404392585@nixpkgs.nixlore.dev>
In-Reply-To: <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404392585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -533,6 +542,13 @@ in
> [...]
>      (mkIf cfgZfs.enabled {
>        assertions = [
> +        {
> +          assertion = cfgZfs.modulePackage.version == cfgZfs.package.version;
> +          message = ''
> +            The kernel module and the userspace tooling versions
> +            are not matching, this is an unsupported usecase.
> +          '';

```suggestion
          message = "The kernel module and the userspace tooling versions are not matching, this is an unsupported usecase.";
```
not need to span this over two lines in the terminal
