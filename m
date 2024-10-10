From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 16:54:22 +0000
Message-ID: <334482.rc1795803714@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795803714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +                "${cfg.package}/bin/pr-tracker"
> +                "--source-url ${escapeShellArg cfg.sourceUrl}"
> +                "--user-agent ${escapeShellArg cfg.userAgent}"
> +                "--path ${cfg.nixpkgsClone.cloneDir}"
> +                "--remote ${cfg.nixpkgsClone.remote}"
> +              ]
> +              ++ optionals (cfg.mountPath != null) [ "--mount ${cfg.mountPath}" ]
> +            );

```suggestion
            ExecStart = concatStringsSep " " (escapeShellArg (
              [
                "${cfg.package}/bin/pr-tracker"
                "--source-url ${cfg.sourceUrl}"
                "--user-agent ${cfg.userAgent}"
                "--path ${cfg.nixpkgsClone.cloneDir}"
                "--remote ${cfg.nixpkgsClone.remote}"
              ]
              ++ optionals (cfg.mountPath != null) [ "--mount ${cfg.mountPath}" ]
            ));
```
