From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Thu, 27 Mar 2025 16:40:53 +0000
Message-ID: <385587.rc2017093669@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2017093669
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,162 @@
> [...]
> +      maxNumTags = 2000;
> +      maxTagValSize = 1024;
> +    };
> +
> +    relay = {
> +      bind = "127.0.0.1";
> +      port = 7777;
> +      nofiles = 1000000;

Tried running this service without any configuration (just `services.strfry.enable = true;`) and it's not working:
```
Mar 27 18:27:00 localhost systemd[1]: Started strfry.
Mar 27 18:27:00 localhost strfry[230735]: date       time         ( uptime  ) [ thread name/id ]   v|
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.102 (   0.021s) [main thread     ]INFO| arguments: /nix/store/sqp0w0p1226357sszvqr4khfk6gihbnb-strfry-1.0.4/bin/strfry --config=/nix/store/7f631ngb8ysrg0ma>
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.102 (   0.021s) [main thread     ]INFO| Current dir: /var/lib/strfry
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.102 (   0.021s) [main thread     ]INFO| stderr verbosity: 0
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.102 (   0.021s) [main thread     ]INFO| -----------------------------------
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.102 (   0.021s) [main thread     ]INFO| CONFIG: Loading config from file: /nix/store/7f631ngb8ysrg0ma0zay9f5i1c14b0gl-config.json
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.111 (   0.031s) [main thread     ]INFO| CONFIG: successfully installed
Mar 27 18:27:00 localhost strfry[230735]: strfry error: Unable to set NOFILES limit to 1000000, exceeds max of 524288
Mar 27 18:27:00 localhost strfry[230735]: 2025-03-27 18:27:00.112 (   0.031s) [main thread     ]INFO| atexit
Mar 27 18:27:00 localhost systemd[1]: strfry.service: Main process exited, code=exited, status=1/FAILURE
Mar 27 18:27:00 localhost systemd[1]: strfry.service: Failed with result 'exit-code'.
Mar 27 18:27:00 localhost systemd[1]: strfry.service: Scheduled restart job, restart counter is at 5.
Mar 27 18:27:00 localhost systemd[1]: strfry.service: Start request repeated too quickly.
Mar 27 18:27:00 localhost systemd[1]: strfry.service: Failed with result 'exit-code'.
Mar 27 18:27:00 localhost systemd[1]: Failed to start strfry.
```
