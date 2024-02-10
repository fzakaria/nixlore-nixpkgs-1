From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 10 Feb 2024 18:24:37 +0000
Message-ID: <276695.c1937089048@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-1937089048
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your contribution @katexochen, as well as @malt3, @drupol for your reviews.

I did some quick testing :
- built with `nixpkgs-review`, 280 packages all built successfully on my side as well.
- Tested building with an extension
- Tested building with `immutableConfig false`

It looks good to me, however I believe there is still some configuration file that are not immutable, not sure if that's something that should be notified upstream as well in https://github.com/Azure/azure-cli/issues/28093, just noting down this behavior here, if anyone wants to take a stab at it, in following PRs, this would require extending the current patch for the immutable config.

<pre lang=bash>
[nix-shell:~/.cache/nixpkgs-review/pr-276695-1/nixpkgs/result]$ ./bin/az configure

Welcome to the Azure CLI! This command will guide you through logging in and setting some default values.

Your settings can be found at /home/zwei/.azure/config
Your current configuration is as follows:

[cloud]
name = AzureCloud

[core]
output = yamlc
collect_telemetry = no
cache_ttl = 10

[logging]
enable_log_file = no

Environment variables:
AZURE_IMMUTABLE_DIR = /nix/store/gb8sqs1r9r9ggwni0sacmiqhw03zlbvh-python3.11-azure-cli-2.56.0/etc/azure
AZURE_EXTENSION_DIR = /nix/store/xbvfvl2xccyvk330pqpqy6dc21hf17bc-azure-cli-extensions

Do you wish to change your settings? (y/N): y

What default output format would you like?
 [1] json - JSON formatted output that most closely matches API responses.
 [2] jsonc - Colored JSON formatted output that most closely matches API responses.
 [3] table - Human-readable output format.
 [4] tsv - Tab- and Newline-delimited. Great for GREP, AWK, etc.
 [5] yaml - YAML formatted output. An alternative to JSON. Great for configuration files.
 [6] yamlc - Colored YAML formatted output. An alternative to JSON. Great for configuration files.
 [7] none - No output, except for errors and warnings.
Please enter a choice [Default choice(6)]: 2

Would you like to enable logging to file? (y/N): y

...
...

[nix-shell:~/.cache/nixpkgs-review/pr-276695-1/nixpkgs/result]$ cat ~/.azure/config
[cloud]
name = AzureCloud

[core]
output = jsonc
collect_telemetry = no
cache_ttl = 10

[logging]
enable_log_file = yes
</pre>

There is one last issue about using `pkgs/by-name` that needs to be addressed, I believe, @drupol could you please let us know, if the move to `pkgs/by-name` needs to be done for the `azure-cli` package : https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1464704089

The rest of the dependencies will still have to stay in python packages, I think.
