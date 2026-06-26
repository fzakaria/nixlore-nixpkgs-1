From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Fri, 26 Jun 2026 09:28:42 +0000
Message-ID: <399463.rc3480438153@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2807342954@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2807342954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r3480438153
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

> Above comment is in response to helping me with it (thanks again!) - I agree this is could be better. There's a flake [here](https://github.com/BenediktSeidl/nixos-check_mk_agent-overlay) that just uses `enableSmartPlugin = true;` which would be far nicer, but, it's old and I have no idea if it still works. Some documentation or examples of how to add plugins and local checks would definitely be useful.

I would not package all available plugins separately as the module options are already quite plentiful. My use case does not need any plugins, thus I would not be interested in supporting all plugins.
Would adding some documentation help?
