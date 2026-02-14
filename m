From: "Azelphur" <Azelphur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 14 Feb 2026 20:47:33 +0000
Message-ID: <399463.rc2807908588@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2807342954@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2807342954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2807908588
X-GitHub-Login: Azelphur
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

Above comment is in response to helping me with it (thanks again!) - I agree this is could be better. There's a flake [here](https://github.com/BenediktSeidl/nixos-check_mk_agent-overlay) that just uses `enableSmartPlugin = true;` which would be far nicer, but, it's old and I have no idea if it still works. Some documentation or examples of how to add plugins and local checks would definitely be useful. 

In case anyone else is stuck on the same problem, I managed to get it working with this:

```nix
let
  smart = pkgs.writeShellApplication {
    name = "smart";
    runtimeInputs = [ pkgs.smartmontools ];
    text = builtins.readFile ./smart;
    checkPhase = ""; 
  };
in {
  services.cmk-agent = {
    enable = true;
    package = pkgs.checkmk-agent.override {
      plugins = [
        (pkgs.runCommandNoCC "smart" {} ''
          echo $out
          mkdir -p $out
          ln -s ${smart}/bin/smart $out/smart
        '')
      ];
    };
  };
}
```

`./smart` [is the latest version of the smart check](https://github.com/Checkmk/checkmk/blob/master/agents/plugins/smart) - the older version contains a call to `which` to check if smartctl is installed, which doesn't work (I'm unsure why) but the latest version does that check differently and works, so I swapped to that.
