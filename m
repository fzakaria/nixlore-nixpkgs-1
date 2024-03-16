From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gatus: init module
Date: Sat, 16 Mar 2024 16:30:23 +0000
Message-ID: <294469.rc1527197781@nixpkgs.nixlore.dev>
In-Reply-To: <294469.patch.f1daa46d4547@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev> <294469.patch.f1daa46d4547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469#discussion_r1527197781
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gatus.nix b/nixos/modules/services/monitoring/gatus.nix
> @@ -0,0 +1,147 @@
> [...]
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          Restart = "always";
> +          ExecStart = getExe cfg.package;
> +          StateDirectory = "gatus";
> +          SyslogIdentifier = "gatus";
> +          EnvironmentFile = lib.mkIf (! isNull cfg.environmentFile) cfg.environmentFile;

```suggestion
          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
```
