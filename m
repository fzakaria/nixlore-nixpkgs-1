From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scrutiny: use genJqSecretsReplacementSnippet
Date: Thu, 20 Mar 2025 10:49:44 +0000
Message-ID: <320672.rc2005306972@nixpkgs.nixlore.dev>
In-Reply-To: <320672.patch.eca4c6ea1911@nixpkgs.nixlore.dev>
References: <320672@nixpkgs.nixlore.dev> <320672.patch.eca4c6ea1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320672#discussion_r2005306972
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -36,6 +37,8 @@ in
>            Scrutiny settings to be rendered into the configuration file.
>  
>            See https://github.com/AnalogJ/scrutiny/blob/master/example.scrutiny.yaml.
> +
> +          Options containing secret data should be set to an attribute set containing the attribute `_secret` - a string pointing to a file containing the value the option should be set to.

> ... a string ...

Since https://github.com/NixOS/nixpkgs/pull/325217, genJqSecretsReplacementSnippet also supports structured (json) secrets.  Not sure if this info is useful here though.
