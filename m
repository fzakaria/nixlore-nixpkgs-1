From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Tue, 20 Feb 2024 20:49:13 +0000
Message-ID: <289999.rc1496484604@nixpkgs.nixlore.dev>
In-Reply-To: <289999.rc1496449236@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.rc1496449236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1496484604
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,234 @@
> [...]
> +      libname=$(basename $lib)
> +      install_name_tool -id "$libname" "$lib"
> +      install_name_tool "''${change_args[@]}" "$lib"
> +    done
>    '';
>  
> -  doInstallCheck = true;
> +  # Tests fail on darwin as ovftool tries many things that breaks the sandbox.

These are the logs from Sandboxd durring the InstallCheck. Notably, it's trying to read `/private/etc/passwd`

```
error	12:40:21.842670-0800	kernel	Sandbox: bash(48538) deny(1) sysctl-write kern.system_version_compat
error	12:40:21.844640-0800	kernel	Sandbox: bash(48538) deny(1) file-read-data /private/etc/passwd
error	12:40:21.844721-0800	kernel	Sandbox: bash(48538) deny(1) file-read-metadata /private/etc/passwd
error	12:40:21.845894-0800	kernel	Sandbox: bash(48538) deny(1) mach-lookup com.apple.system.notification_center
error	12:40:21.857345-0800	kernel	Sandbox: bash(48538) deny(1) mach-lookup com.apple.diagnosticd
error	12:40:21.868379-0800	kernel	Sandbox: bash(48538) deny(1) file-read-data /private/etc/passwd
error	12:40:21.868424-0800	kernel	Sandbox: bash(48538) deny(1) file-read-metadata /private/etc/passwd
error	12:40:21.869431-0800	kernel	Sandbox: bash(48538) deny(1) mach-lookup com.apple.diagnosticd
error	12:40:25.883889-0800	kernel	Sandbox: ovftool(48538) deny(1) file-read-data /dev/autofs_nowait
error	12:40:25.904944-0800	kernel	Sandbox: ovftool(48538) deny(1) file-read-metadata /private/var/db/timezone/zoneinfo
error	12:40:25.905636-0800	kernel	4 duplicate reports for Sandbox: ovftool(48538) deny(1) file-read-metadata /private/var/db/timezone/zoneinfo
error	12:40:25.905646-0800	kernel	Sandbox: ovftool(48538) deny(1) file-read-data /private/etc/passwd
error	12:40:25.905668-0800	kernel	Sandbox: ovftool(48538) deny(1) file-read-metadata /private/etc/passwd
error	12:40:25.905790-0800	kernel	Sandbox: ovftool(48538) deny(1) mach-lookup com.apple.diagnosticd
error	12:40:25.906562-0800	kernel	Sandbox: ovftool(48538) deny(1) file-read-data /private/etc/passwd
error	12:40:25.906586-0800	kernel	Sandbox: ovftool(48538) deny(1) file-read-metadata /private/etc/passwd
error	12:40:25.906658-0800	kernel	Sandbox: ovftool(48538) deny(1) mach-lookup com.apple.diagnosticd
```
