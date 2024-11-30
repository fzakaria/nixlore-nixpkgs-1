From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: 7.1.0 -> 7.1.1
Date: Sat, 30 Nov 2024 11:15:40 +0000
Message-ID: <360373.c2508926498@nixpkgs.nixlore.dev>
In-Reply-To: <360373@nixpkgs.nixlore.dev>
References: <360373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360373#issuecomment-2508926498
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts `ug+` and `ugrep+` should use absolute paths to `ug` and `ugrep`, as right now they depend on everything being in the `$PATH`:

```shell
$ results/ugrep-x86_64-linux/bin/ug+
results/ugrep-x86_64-linux/bin/ug+: line 3: ugrep: command not found
results/ugrep-x86_64-linux/bin/ug+: line 9: ugrep: command not found
results/ugrep-x86_64-linux/bin/ug+: line 18: ug: command not found
```

or they should be wrapped.

Don't hesitate to include the patch from https://rfc1149.pastes.sh/ugrep-pathes.diff inside yours if you wish.
