From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ddclient: race condition (in systemd?)
Date: Tue, 22 Oct 2024 06:49:15 +0000
Message-ID: <350408.c2428395785@nixpkgs.nixlore.dev>
In-Reply-To: <350408@nixpkgs.nixlore.dev>
References: <350408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350408#issuecomment-2428395785
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the ExecStartPre= line (with the shell script that fails with `install: invalid user 'ddclient'`) is prefixed with "!".

`man systemd.service` has this to say about the exclamation mark:

```
├────────┼─────────────────────────────────────────────────────────────────────────────────┤
│ "!"    │ Similar to the "+" character discussed above this permits invoking command      │
│        │ lines with elevated privileges. However, unlike "+" the "!" character           │
│        │ exclusively alters the effect of User=, Group= and SupplementaryGroups=, i.e.   │
│        │ only the stanzas that affect user and group credentials. Note that this setting │
│        │ may be combined with DynamicUser=, in which case a dynamic user/group pair is   │
│        │ allocated before the command is invoked, but credential changing is left to the │
│        │ executed process itself.                                                        │
├────────┼─────────────────────────────────────────────────────────────────────────────────┤
```

So it explicitly says that the dynamic user/group is allocated before the command is invoked. But it isn't fully reliable?
