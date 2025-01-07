From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Don't force http with Caddy
Date: Tue, 07 Jan 2025 12:50:22 +0000
Message-ID: <327743.c2575224666@nixpkgs.nixlore.dev>
In-Reply-To: <327743@nixpkgs.nixlore.dev>
References: <327743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327743#issuecomment-2575224666
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is failing because of invalid default logging configuration from the caddy module:

```
vm-test-run-dokuwiki> dokuwiki_caddy # [   18.521644] caddy[936]: {"level":"info","ts":1736252076.087641,"msg":"using config from file","file":"/etc/caddy/caddy_config"}
vm-test-run-dokuwiki> dokuwiki_caddy # [   18.538640] caddy[936]: {"level":"info","ts":1736252076.1057036,"msg":"adapted config to JSON","adapter":"caddyfile"}
vm-test-run-dokuwiki> dokuwiki_caddy # [   18.546695] caddy[936]: Error: loading initial config: loading new config: setting up custom log 'log0': opening log writer using &logging.FileWriter{Filename:"/var/log/caddy/access-http://site1.local.log", Mode:0
x0, Roll:(*bool)(nil), RollSizeMB:0, RollCompress:(*bool)(nil), RollLocalTime:false, RollKeep:0, RollKeepDays:0}: open /var/log/caddy/access-http://site1.local.log: no such file or directory
vm-test-run-dokuwiki> dokuwiki_caddy # [   18.561471] systemd[1]: caddy.service: Main process exited, code=exited, status=1/FAILURE
```

I bisected the test failure and found 7c52e7a08b9c509362e005969c77fff1274418b8 as the first bad commit. Looks like previous caddy versions ignored errors while opening the log file. I think this should be fixed in the caddy module so that it does not generate invalid configuration.
