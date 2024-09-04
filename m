From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: allow overriding package
Date: Wed, 04 Sep 2024 12:21:17 +0000
Message-ID: <339459.rc1743678795@nixpkgs.nixlore.dev>
In-Reply-To: <339459.patch.15b474ae0588@nixpkgs.nixlore.dev>
References: <339459@nixpkgs.nixlore.dev> <339459.patch.15b474ae0588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339459#discussion_r1743678795
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
> @@ -86,7 +88,7 @@ in
>          {
>            Restart = "always";
>            ExecStart = with cfg; concatStringsSep " " ([
> -            "${pkgs.endlessh-go}/bin/endlessh-go"
> +            "${cfg.package}/bin/endlessh-go"

```suggestion
            (lib.getExe cfg.package)
```
