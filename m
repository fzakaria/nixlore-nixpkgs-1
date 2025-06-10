From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix-tlspol: init
Date: Tue, 10 Jun 2025 07:50:08 +0000
Message-ID: <415482.c2958032355@nixpkgs.nixlore.dev>
In-Reply-To: <415482@nixpkgs.nixlore.dev>
References: <415482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415482#issuecomment-2958032355
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very clean :+1: 

Given that this is a postfix-specialized service, where the config is not quite obvious but also practically identical in nearly all configs, perhaps we can add a config flag that configures it for the postfix service? e.g. a boolean "enablePostfixConfig" that adds a config like this:

```nix
    # see https://github.com/Zuplu/postfix-tlspol?tab=readme-ov-file#postfix-configuration
    services.postfix.config.smtp_dns_support_level = "dnssec";
    services.postfix.config.smtp_tls_security_level = "dane";
    services.postfix.config.smtp_tls_policy_maps = let
      address = if (lib.hasPrefix "unix:" cfg.settings.address) then cfg.address else "inet:${cfg.address}";
    in "socketmap:${address}:QUERYwithTLSRPT";
```
