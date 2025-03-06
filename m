From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Thu, 06 Mar 2025 13:15:30 +0000
Message-ID: <381432.rc1983337245@nixpkgs.nixlore.dev>
In-Reply-To: <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r1983337245
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -9,28 +9,57 @@ let
> [...]
> +        SigningTable = "refile:${cfg.keyPath}/SigningTable";
> +      }
> +    else
> +      (lib.optionalAttrs (cfg.trustedHosts != [ ]) {
> +        InternalHosts = "refile:/etc/opendkim/TrustedHosts";
> +        ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
> +      })
> +      // cfg.settings;

```suggestion
  mergedSettings =
    cfg.settings
    // lib.optionalAttrs (cfg.domainConfigs != { }) {
      KeyTable = "refile:${cfg.keyPath}/KeyTable";
      SigningTable = "refile:${cfg.keyPath}/SigningTable";
    }
    // lib.optionalAttrs (cfg.trustedHosts != [ ]) {
      InternalHosts = "refile:/etc/opendkim/TrustedHosts";
      ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
    };
```

I think this is what you are trying to do?
