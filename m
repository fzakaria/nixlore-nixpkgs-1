From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Tue, 27 May 2025 16:35:08 +0000
Message-ID: <381432.rc2109668001@nixpkgs.nixlore.dev>
In-Reply-To: <381432.rc2109474318@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.rc2109474318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r2109668001
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -9,28 +9,50 @@ let
> [...]
> +
> +  args =
> +    if cfg.domainConfigs != { } then
> +      [
> +        "-f"
> +        "-l"
> +        "-p"
> +        cfg.socket

So you're saying that extracting the common arguments would increase complexity? I’d actually argue the opposite. Duplicated code usually *increases* complexity and makes maintenance harder. By factoring out the shared parts, we reduce repetition and make the logic easier to follow.

Here’s your refactored version with the common flags extracted from the `if/else` branches:

```nix
args = [
  "-f"
  "-l"
  "-p"
  cfg.socket  
] ++ 
  if cfg.domainConfigs != { } then
    [
      "-x"
      configFile
    ]
  else
    [
      "-d"
      cfg.domains
      "-k"
      "${cfg.keyPath}/${cfg.selector}.private"
      "-s"
      cfg.selector
    ]
    ++ lib.optionals (cfg.configFile != null) [
      "-x"
      cfg.configFile
    ];
```

It is also now much clearer to see that the `-x` argument can potentially appear twice, which might warrant further discussion or clarification. Perhaps something that would have been easy to miss with the duplicated logic.
