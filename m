From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Mon, 23 Oct 2023 17:45:34 +0000
Message-ID: <262915.rc1369042384@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1369042384
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +          You must configure the sendmail setuid wrapper (services.mail.sendmailSetuidWrapper)
> +          or services.certspotter.sendmailPath
> +        '';
> +      }
> +    ];
> +
> +    services.certspotter.sendmailPath = lib.mkMerge [
> +      (lib.mkIf (config.services.mail.sendmailSetuidWrapper != null) (lib.mkOptionDefault "/run/wrappers/bin/sendmail"))

```suggestion
      (lib.mkIf (config.services.mail.sendmailSetuidWrapper != null) (lib.mkOptionDefault "${config.security.wrapperDir}/${config.services.mail.sendmailSetuidWrapper.program}"))
```
and maybe made shorter with some aliases. Based on [this](https://github.com/NixOS/nixpkgs/blob/4bbcae56626ea3daee8ce75ea008380f038a6290/nixos/modules/services/networking/hylafax/options.nix#L84-L87)
