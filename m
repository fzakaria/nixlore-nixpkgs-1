From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Thu, 19 Oct 2023 16:33:51 +0000
Message-ID: <261378.rc1365831367@nixpkgs.nixlore.dev>
In-Reply-To: <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1365831367
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,84 @@
> [...]
> +    systemd.services.auto-epp = lib.mkIf cfg.enable {
> +      enable = true;
> +      after = [ "multi-user.target" ];
> +      description = "auto-epp - Automatic EPP Changer for amd-pstate-epp";
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "root";
> +        ExecStart = "${cfg.package}/bin/auto-epp";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
