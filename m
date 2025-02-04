From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Tue, 04 Feb 2025 19:04:43 +0000
Message-ID: <376490.rc1941748546@nixpkgs.nixlore.dev>
In-Reply-To: <376490.patch.16cdde80082e@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.patch.16cdde80082e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1941748546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -431,6 +437,14 @@ in
>          default = true;
>        };
>  
> +      extraJsonFile = mkOption {
> +        description = "File with JSON data for provisioning persons, groups & systems. Options set in this file take
> +          precedence over values set using the other options. In the case of duplicates, `jq` will remove all but the last one
> +          when merging this file with the options. The accepted JSON schema can be found at https://github.com/oddlama/kanidm-provision#json-schema.";

```suggestion
        description = ''
          A JSON file for provisioning persons, groups & systems.
          Options set in this file take precedence over values set using the other options.
          In the case of duplicates, `jq` will remove all but the last one
          when merging this file with the options.
          The accepted JSON schema can be found at <https://github.com/oddlama/kanidm-provision#json-schema>.
        '';
```
