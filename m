From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 02 Apr 2024 09:48:53 +0000
Message-ID: <287236.c2031556157@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2031556157
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > seems like there is no `NeedLogin` anymore in the status
>
> It should though. This is how it looks like on master:

Weird as it is NixOS tests have different output (probably never gets to [this message](https://github.com/netbirdio/netbird/blob/1a7e2051db312ed236e468ea0d2371bde24a393a/client/cmd/status.go#L143-L153) on the first run anymore), after adding `assert False, output` the tests give me:
```
...
  File "<string>", line 5, in <module>
AssertionError: Daemon version: 0.26.3
CLI version: 0.26.3
Management: Disconnected
Signal: Disconnected
Relays: 0/0 Available
Nameservers: 0/0 Available
FQDN: 
NetBird IP: N/A
Interface type: N/A
Quantum resistance: false
Routes: -
Peers count: 0/0 Connected

kill vlan (pid 7)
```
probably caused by NixOS tests being run offline?
