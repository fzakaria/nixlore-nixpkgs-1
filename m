From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Thu, 27 Feb 2025 22:32:47 +0000
Message-ID: <371458.rc1974430370@nixpkgs.nixlore.dev>
In-Reply-To: <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.patch.8cbcf5b6699e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r1974430370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = cfg.dataDir;
> +        WorkingDirectory = "/var/lib/${cfg.dataDir}";
> +        ExecStart = "${lib.getExe cfg.package}";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
