From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot --flake .` fails due to build error for `git-2.42.0`
Date: Sat, 30 Mar 2024 14:41:53 +0000
Message-ID: <300212.c2028092123@nixpkgs.nixlore.dev>
In-Reply-To: <300212@nixpkgs.nixlore.dev>
References: <300212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300212#issuecomment-2028092123
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a similar problem but I'm not sure if they are related.

Not sure why you think it's related, other than that it's a build error with git, but if you think it's because of:

`stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context`,

please see [this](https://github.com/NixOS/nixpkgs/issues/214822) issue.

It might be related, but, at least in the log, I didn't see the same error:

```
install -d -m 755 /usr/local/libexec/git-core
install: cannot create directory '/usr': Permission denied
make: *** [Makefile:69: install] Error 1
make: Leaving directory '/build/git-2.42.0/contrib/subtree'
```

This might definetly also be related to home-manager though, since you said that you're also using it, which would at least make it kind of related, just wanted to give you some feedback.
