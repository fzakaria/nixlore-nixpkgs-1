From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Sun, 14 Jan 2024 23:42:35 +0000
Message-ID: <279870.c1891113756@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-1891113756
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @hensou 
How did you install bicep ?

It is possible to install it by running `az bicep install` and then install it under `$HOME/.azure/bin` or `$AZURE_CONFIG_DIR` (if defined in your shell configuration file) which is clearly out of the store. Hence it's very unlikely to work as mentioned here : https://nix.dev/permalink/stub-ld

This bug I'd say is due to two current issues which are more general that we have the CLI :  
- Some configuration file of `azure-cli` is outside the nix store and the CLI can download binaries in `$HOME/.azure/bin` or in `$AZURE_CONFIG_DIR/bin` if it is defined.
- Work has started to convert the configuration file into something in the store but it's major change in the azure-cli package, see https://github.com/NixOS/nixpkgs/pull/276695 (introducing the AZURE_IMMUTABLE configuration file) 

[upstream code defines the config directory here](https://github.com/Azure/azure-cli/blob/248054ec7c0a045ff597231cd86f3b605cc79231/src/azure-cli-core/azure/cli/core/_environment.py#L10-L12)  and the [bicep subcommand seems to use it here](https://github.com/Azure/azure-cli/blob/248054ec7c0a045ff597231cd86f3b605cc79231/src/azure-cli/azure/cli/command_modules/resource/_bicep.py#L41
)

A quick workaround **if bicep was packaged in nixpkgs**, would be to configure the CLI to always use Bicep from the PATH, setting it to `bicep.use_binary_from_path=True` (output of `az bicep --help`) : 
```
az config set bicep.use_binary_from_path=True/False/if_found_in_ci
            Specify whether to use Bicep CLI from PATH or not. The default value is if_found_in_ci.
```

But that is not possible since bicep is not packaged in Nixpkgs.
