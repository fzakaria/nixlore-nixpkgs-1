From: "treyfortmuller" <treyfortmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.tailscale: tailscaled-autoconnect.service fails with extraUpFlags --login-server
Date: Mon, 05 Jan 2026 00:10:20 +0000
Message-ID: <399578.c3708560665@nixpkgs.nixlore.dev>
In-Reply-To: <399578@nixpkgs.nixlore.dev>
References: <399578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399578#issuecomment-3708560665
X-GitHub-Login: treyfortmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue as OP today, didn't expect the behavior `escapeShellArgs` with respect to elements of this list which have spaces in them:

```
nix-repl> lib.escapeShellArgs [ "--ssh" "--hostname foobar" "--operator my-user" ]
"--ssh '--hostname foobar' '--operator my-user'"
```

causes the following error from `tailscale up`

```
flag provided but not defined: -hostname my-user
``` 

Agreed there's not really a bug here, lets just update the `example` for the `extraUpFlags` options to include a multi-word argument?
