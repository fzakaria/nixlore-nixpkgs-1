From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Thu, 22 May 2025 13:57:17 +0000
Message-ID: <409348.c2901331381@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2901331381
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce it in a VM but couldn't, this is what I tried:
- add some glance config from the example

glance config
```nix
  services.glance = {
    enable = true;
    settings = {
      pages = [
        {
          columns = [
            {
              size = "full";
              widgets = [
                {
                  type = "calendar";
                }
              ];
            }
          ];
          name = "Calendar";
        }
      ];
    };
  };
```
- build with nixpkgs at b4667dba16e62bd6f589383d1d23c4084545ad6c (before the glance secret PR), switch to the config
- observe new glance service starting without issues
- build with nixpkgs at aaf817bb5b0d2c7bb7892fb158292805f8927d65 (after the glance secret PR), switch to the config
- observe that glance-start-pre and replace-secret packages were added (via nvd) as expected, but the glance systemd service is still running without errors (manually restarting the service also works without errors)

It's also possible that not https://github.com/NixOS/nixpkgs/pull/395551 is causing the issue but something else (for example systemd changes, I haven't done any search for these), it would be helpful if you could share the old and new nixpkgs revision that caused this issue @jaredmontoya @wyndon. The best would be to link the commit to your config (if it's public) where you found this bug

Looking at the suspected PR and the history, I couldn't find why the `glance` user would be missing at that time, it was using DynamicUser with glance service name from the module's start, so the user should've existed
