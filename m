From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script
Date: Fri, 12 Jan 2024 02:30:25 +0000
Message-ID: <273929.c1888336426@nixpkgs.nixlore.dev>
In-Reply-To: <273929@nixpkgs.nixlore.dev>
References: <273929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273929#issuecomment-1888336426
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt: On an affected system, I don’t see `chown`/`fchown` in the list returned by the command you posted unless I remove `~@privileged` from the `SystemCallFilter` setting in the service file. Correspondingly `systemd-analyze syscall-filter` lists `@chown` as being part of the `@privileged` set (which kinda makes sense if you think about it).

System configuration:
  * Linux 5.10.120-xen (provided by hosting company)
  * NixOS 23.11
  * systemd 254.6
 
This service configuration works though:

```
SystemCallFilter=@system-service @pkey
SystemCallFilter=~@privileged @resources
SystemCallFilter=@chown
```
