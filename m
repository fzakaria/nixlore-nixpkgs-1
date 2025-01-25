From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Sat, 25 Jan 2025 12:56:40 +0000
Message-ID: <376490.rc1929538620@nixpkgs.nixlore.dev>
In-Reply-To: <376490.rc1929535190@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.rc1929535190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1929538620
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -431,6 +437,14 @@ in
>          default = true;
>        };
>  
> +      extraJsonFile = mkOption {
> +        description = "File with JSON data for provisioning persons, groups & systems. Nix options take
> +          precedence over the contents of this file. The accepted JSON schema can be found at

my initial thought process was that usually when I see `extraSomethingFile`, that file gets appended at the end of the generated config file - as an 'extra'

a quick grep on nixpkgs shows that you're probably right & that the file should take precedence:

```
$> rg "takes precede"

[...]

nixos/modules/services/web-servers/nginx/default.nix
598:          This option takes precedence over {option}`defaultListenAddresses` and

nixos/modules/services/web-apps/pict-rs.nix
34:        This option takes precedence over dataDir.
43:        This option takes precedence over dataDir.

nixos/modules/services/continuous-integration/gitlab-runner.nix
232:        {option}`configFile` takes precedence over {option}`services`.

nixos/modules/programs/less.nix
56:          {option}`configFile` takes precedence over {option}`commands`,

[...]

nixos/modules/services/monitoring/cadvisor.nix
62:          {option}`storageDriverPasswordFile` also takes precedence over {option}`storageDriverPassword`.
71:          {option}`storageDriverPasswordFile` takes precedence over {option}`storageDriverPassword`

nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
43:        {option}`commonConfigurationFile` takes precedence over {option}`commonConfiguration`.
58:        {option}`commonConfigurationFile` takes precedence over {option}`commonConfiguration`.
84:        {option}`configurationFile` takes precedence over {option}`configuration`.
99:        {option}`configurationFile` takes precedence over {option}`configuration`.

nixos/modules/services/misc/bepasty.nix
87:                    which takes precedence over {option}`secretKey`.
98:                    {option}`secretKeyFile` takes precedence over {option}`secretKey`.

[...]

```
