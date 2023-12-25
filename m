From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl edit` uses GNU `nano`
Date: Mon, 25 Dec 2023 23:18:53 +0000
Message-ID: <276778.c1869148629@nixpkgs.nixlore.dev>
In-Reply-To: <276778@nixpkgs.nixlore.dev>
References: <276778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276778#issuecomment-1869148629
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay then, thanks for your (fast) answer. I'm not that familiar with sudo.

[This](https://unix.stackexchange.com/a/408419) StackExchange answer to a user with the same question has a solution. Can't we just append `Defaults:root,%wheel  env_keep += "EDITOR"` to `/etc/sudoers` to enable the pass-through of the default editor?

I (as a fairly new NixOS/ Linux user) think this is something the configuration should take care of implicitly when setting a default editor.
It should include cases where sudo is a prepended - it's just more convenient and surely won't break anything to expose this one domain-specific environment variable.
Seems like there similar cases with the following:

```shell
$ sudo cat /etc/sudoers
# ...
# Keep terminfo database for root and %wheel.
Defaults:root,%wheel env_keep+=TERMINFO_DIRS
Defaults:root,%wheel env_keep+=TERMINFO
```

What do you think?
