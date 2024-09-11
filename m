From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Wed, 11 Sep 2024 13:01:12 +0000
Message-ID: <325037.c2343609809@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2343609809
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though it works when I add these commits to my config and rebuild, tests appear to be failing:

```
default # [  968.400197] systemd[1]: miniflux.service: Scheduled restart job, restart counter is at 183.
default # [  968.405866] systemd[1]: Starting Miniflux database setup...
default # [  968.471223] n9qh3r1l0sqamvrqpxz3syvqgd7yrl06-miniflux-pre-start[5711]: NOTICE:  extension "hstore" already exists, skipping
default # [  968.476451] n9qh3r1l0sqamvrqpxz3syvqgd7yrl06-miniflux-pre-start[5711]: CREATE EXTENSION
default # [  968.482399] systemd[1]: miniflux-dbsetup.service: Deactivated successfully.
default # [  968.493215] systemd[1]: Finished Miniflux database setup.
default # [  968.497975] systemd[1]: miniflux.service: Failed to load environment files: No such file or directory
default # [  968.504917] systemd[1]: miniflux.service: Failed to spawn 'start' task: No such file or directory
default # [  968.506880] systemd[1]: miniflux.service: Failed with result 'resources'.
default # [  968.511316] systemd[1]: Failed to start Miniflux service.
```
