From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 14 Feb 2026 10:57:16 +0000
Message-ID: <399463.rc2807342954@nixpkgs.nixlore.dev>
In-Reply-To: <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.patch.50a4475ed2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2807342954
X-GitHub-Login: NobbZ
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

Can you please document better that the executables have to live on the toplevel of the `plugins` drvs? It is counterintuitive that they are not allowed to be in `$out/bin`.

Also why *copy* them? Linking would save some space even without hardlinking.

In general I think linking `$out/bin`s content into the plugin/local folder would generally allow for much more flexibility when writing the plugin.
