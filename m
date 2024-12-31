From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Tue, 31 Dec 2024 01:02:07 +0000
Message-ID: <308700.c2566048064@nixpkgs.nixlore.dev>
In-Reply-To: <308700@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#issuecomment-2566048064
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, it seems that pgbouncer handles reloads differently. This causes the daemon to hang indefinitely. You can see more details in issue #507 on GitHub: https://github.com/pgbouncer/pgbouncer/issues/507.

Re-adding the following code to my `systemd.services.pgbouncer` definition resolves the issue:

``` 
serviceConfig = {
    Type = "notify-reload";
    ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
}; 
```

Maybe the removal of the change should be reverted?
