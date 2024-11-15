From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/teleport: add required utils to path
Date: Fri, 15 Nov 2024 12:44:20 +0000
Message-ID: <332810.c2478733617@nixpkgs.nixlore.dev>
In-Reply-To: <332810@nixpkgs.nixlore.dev>
References: <332810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332810#issuecomment-2478733617
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if `teleport` needs these to be set-uid, that could be done by using the `security.wrappers` options (or just `programs.sudo`, etc, which sit atop that) and adding `/run/wrappers/bin` -- where the set-uid versions of these packages are installed -- to PATH.

Teleport runs as `root` in the first place, so the setuid bit might be irrelevant in that case? Also note that the original issue is about `getent`, not necessarily `sudo` - I've only added `sudo` and the like for completeness sake, since Teleport's documentation mentions binaries from them being required.

Also, Teleport seems to only use `visudo`. It's been a while since I worked on Teleport, but I assume this is to potentially make the new user a sudoer when Teleport is creating them. That part will probably *not* work anyway, since `/etc/sudoers` on NixOS says:

```
# Don't edit this file. Set the NixOS options ‘security.sudo.configFile’
# or ‘security.sudo.extraRules’ instead.
```

I've previously mentioned this as a workaround in the linked issue, and people have confirmed it gets rid of the errors. Again, the error was primarily about `getent`.
