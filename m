From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gns3-server: ubridge doesn't work
Date: Thu, 11 Apr 2024 19:40:20 +0000
Message-ID: <292258.c2050392583@nixpkgs.nixlore.dev>
In-Reply-To: <292258@nixpkgs.nixlore.dev>
References: <292258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292258#issuecomment-2050392583
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, and sorry for the late reply.

I started investigating the issue, looks like it is related to the use of `DynamicUser` in the gns3-server SystemD service which produces this error:

```console
error: failed to inherit capabilities: Operation not permitted
```

[DynamicUser](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=) is a rather complex setting and its use with SUID wrappers (`security.wrappers`) seems to be incompatible.

Indeed, the [SystemD documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#NoNewPrivileges=) states that `DynamicUser` enabled implies `NoNewPrivileges` enabled:

> DynamicUser: [...] NoNewPrivileges= and RestrictSUIDSGID= are implicitly enabled (and cannot be disabled), to ensure that processes invoked cannot take benefit or create SUID/SGID files or directories

And the [NoNewPrivileges argument](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#NoNewPrivileges=) cannot be disabled (in the case DynamicUser is used), and it clearly forbids the service process to elevate privileges, and so to run ubridge SUID wrapper:

> ensures that the service process and all its children can never gain new privileges through execve() (e.g. via setuid or setgid bits, or filesystem capabilities). This is the simplest and most effective way to ensure that a process and its children can never elevate privileges again

As a result, I think we should remove this `DynamicUser` setting in the NixOS module.
Because after thinking about it, [we should not use `DynamicUser`](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md) when we have a complex setup and even in the case of stateful services like GNS3 Server.
