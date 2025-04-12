From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 21:55:49 +0000
Message-ID: <397316.rc2040748903@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040734463@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040734463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040748903
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,19 @@
> [...]
> 
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/${runtimeDirectoryName}";
> +  # <<< TODO: follow RFC 42, need a libconfuse format first >>>
> +  configFile = pkgs.writeText "postsrsd.conf" ''
> +    secrets-file = "''${CREDENTIALS_DIRECTORY}/secrets-file"
> +    domains = { "${cfg.domain}" }

Good idea, done! Given that other, backwards incompatible changes are occurring here, I've opted to remove the old option entirely.

Let me know how I should handle this? A release note? Something else?
