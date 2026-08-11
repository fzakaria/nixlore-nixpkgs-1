From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Tue, 11 Aug 2026 13:32:53 +0000
Message-ID: <399463.rc3758394557@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2807342954@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2807342954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r3758394557
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  major = "2.4.0p12";
> +  patch = "-1";
> +  version = major + patch;
> +
> +  # generate commands to copy all binaries from `packages` into `out`
> +  copyBinaries = (
> +    packages: out:
> +    lib.strings.concatMapStringsSep "\n" (p: ''cp ${lib.attrsets.getBin p}/* "${out}"'') packages

> I want to propose a different solution, in the package build we set ` wrapProgram $out/bin/check_mk_agent \ --set MK_LIBDIR ${toString lib_dir}`, I propose to set `MK_LIBDIR` to e.g. `/var/lib/cmk-agent/plugins` (or in etc) and handle installing plugins inside the module. This would probably be better for rebuilds of the package itself, as changing the plugins would not need a rebuild of the entire package. Any thoughts on this approach?
> 
> P.S the version built from source now symlinks `p/{*,bin/*}`

I have adopted the module to take the (async) plugins as a test here: https://git.zib.de/hpc-s-public/checkmk-agent.nix/-/blob/main/module-plugins.nix?ref_type=heads
