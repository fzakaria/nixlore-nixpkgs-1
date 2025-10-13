From: "MRDGH2821" <MRDGH2821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pangolin stack
Date: Mon, 13 Oct 2025 09:07:47 +0000
Message-ID: <400124.c3396546027@nixpkgs.nixlore.dev>
In-Reply-To: <400124@nixpkgs.nixlore.dev>
References: <400124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400124#issuecomment-3396546027
X-GitHub-Login: MRDGH2821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you mean like this? [@MRDGH2821](https://github.com/MRDGH2821)
>
>   services.pangolin = {
>     enable = true;
>     settings = {
>       flags = {
>         disable_signup_without_invite = true;
>         disable_user_create_org = true;
>       };
>     };
>
>     baseDomain = "website.nl";
>     letsEncryptEmail = "pangolin@${baseDomain}";
>     openFirewall = true;
>     environmentFile = "/etc/nixos/secrets/pangolin.env";
>   };

I have done it like [this](https://github.com/MRDGH2821/nix-config/blob/main/nix/modules/services/pangolin.nix)

But after digging up a bit I find that the configuration is incorrect, despite providing it properly. I may need to do more experimentation with sops-nix

 Pangolin Logs
```log

journalctl -u pangolin.service -n 20 --no-pager
Oct 13 07:44:19 home-lab pangolin[16064]: rm: cannot remove '.next/app-path-routes-manifest.json': Permission denied
Oct 13 07:44:19 home-lab pangolin[16077]: Starting migrations from version 1.10.2
Oct 13 07:44:19 home-lab pangolin[16077]: Migrations to run:
Oct 13 07:44:19 home-lab pangolin[16077]: All migrations completed successfully
Oct 13 07:44:20 home-lab pangolin[16061]: file:///nix/store/if6mdjf3cmp324l6bn4rc2036nijc1ni-pangolin-1.10.3/share/pangolin/dist/server.mjs:1388
Oct 13 07:44:20 home-lab pangolin[16061]:           throw new Error(`Invalid configuration file: ${errors}`);
Oct 13 07:44:20 home-lab pangolin[16061]:                 ^
Oct 13 07:44:20 home-lab pangolin[16061]: Error: Invalid configuration file: Validation error: Server secret must be defined
Oct 13 07:44:20 home-lab pangolin[16061]:     at new Config (file:///nix/store/if6mdjf3cmp324l6bn4rc2036nijc1ni-pangolin-1.10.3/share/pangolin/dist/server.mjs:1388:17)
Oct 13 07:44:20 home-lab pangolin[16061]:     at server/lib/config.ts (file:///nix/store/if6mdjf3cmp324l6bn4rc2036nijc1ni-pangolin-1.10.3/share/pangolin/dist/server.mjs:1514:14)
Oct 13 07:44:20 home-lab pangolin[16061]:     at async server/logger.ts (file:///nix/store/if6mdjf3cmp324l6bn4rc2036nijc1ni-pangolin-1.10.3/share/pangolin/dist/server.mjs:1527:5)
Oct 13 07:44:20 home-lab pangolin[16061]:     at async file:///nix/store/if6mdjf3cmp324l6bn4rc2036nijc1ni-pangolin-1.10.3/share/pangolin/dist/server.mjs:1959:1
Oct 13 07:44:20 home-lab pangolin[16061]: Node.js v22.19.0
Oct 13 07:44:20 home-lab systemd[1]: pangolin.service: Main process exited, code=exited, status=1/FAILURE
Oct 13 07:44:20 home-lab systemd[1]: pangolin.service: Failed with result 'exit-code'.
Oct 13 07:44:20 home-lab systemd[1]: pangolin.service: Consumed 1.556s CPU time, 174.8M memory peak.
Oct 13 07:44:20 home-lab systemd[1]: pangolin.service: Scheduled restart job, restart counter is at 5.
Oct 13 07:44:20 home-lab systemd[1]: pangolin.service: Start request repeated too quickly.
Oct 13 07:44:20 home-lab systemd[1]: pangolin.service: Failed with result 'exit-code'.
Oct 13 07:44:20 home-lab systemd[1]: Failed to start Pangolin reverse proxy tunneling service.

```
