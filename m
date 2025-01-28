From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 28 Jan 2025 11:09:00 +0000
Message-ID: <374070.rc1931973110@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923009615@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923009615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1931973110
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    command = mkOption {
> +      type = types.str;
> +      default = "sync";
> +      description = "The recyclarr command to run (e.g., sync).";
> +    };
> +
> +    configFile = mkOption {

That's the opposite: using `utils.genJqSecretsReplacementSnippet` makes it very easy to integrate with agenix/sops-nix to both set the configuration in nix while leaving secret handling to those tools.

I'm not sure I follow what is troubling you about it.
