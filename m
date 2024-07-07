From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sun, 07 Jul 2024 14:18:52 +0000
Message-ID: <299309.c2212466653@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2212466653
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, are you using the log.file_path parameter.
Because in my installation, setting it to "/var/log/authelia/authelia.log" just make authelia crashing:
```console
juil. 07 16:17:57 nixos authelia[18380]: time="2024-07-07T16:17:57+02:00" level=fatal msg="Cannot configure logger: open /var/log/authelia/authelia.log: read-only file system" stack="github.com/authelia/authelia/v4/internal/commands/root.go:69 (*CmdCtx).RootRunE\ngithub.com/spf13/cobra@v1.8.1/command.go:985                 (*Command).execute\ngithub.com/spf13/cobra@v1.8.1/command.go:1117                (*Command).ExecuteC\ngithub.com/spf13/cobra@v1.8.1/command.go:1041                (*Command).Execute\ngithub.com/authelia/authelia/v4/cmd/authelia/main.go:10      main\nruntime/internal/atomic/types.go:194                         (*Uint32).Load\nruntime/asm_amd64.s:1695                                     goexit"
```
I don't know if it is caused by the update or if it was broken before.

Ps:
I can obviously write in the file using `sudo -u authelia echo test > /var/log/authelia/authelia.log` and read it in the same way.
