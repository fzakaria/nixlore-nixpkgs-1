From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 08 Aug 2026 11:01:53 +0000
Message-ID: <399463.rc3740544402@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2807342954@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2807342954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r3740544402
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

If you wanted to use the same version as the agent package you could use the following 

```nix
services.checkmk-agent.package = pkgs.checkmk-agent.override {
    plugins = [
      (pkgs.writeShellApplication {
        name = "smart";
        runtimeInputs = [ pkgs.smartmontools ];
        text = builtins.readFile "${pkgs.checkmk-agent.src}/agents/plugins/smart";
        bashOptions = [ "errexit" ];
      })
};
```
  
Note that from [here](https://github.com/Checkmk/checkmk/commit/c5251260330a7643b29a27449c26c328e784dddc) the binary lives in `cmk/plugins/smart/agents/smart`.
