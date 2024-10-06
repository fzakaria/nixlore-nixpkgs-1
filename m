From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Sun, 06 Oct 2024 19:12:02 +0000
Message-ID: <343038.rc1789213600@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1789213600
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  installTargets = [ "modules_install" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Kernel modules for MSI Embedded controller";
> +    homepage = "https://github.com/BeardOverflow/msi-ec";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
See https://github.com/BeardOverflow/msi-ec/blob/main/msi-ec.c#L1. `lib.licenses.gpl2` is deprecated.
