From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_systemd:_`run0_--setenv=3DPATH`_doesn=E2=80=99t_actually_se?= =?utf-8?q?t_the_`PATH`_variable?=
Date: Tue, 26 May 2026 21:46:46 +0000
Message-ID: <420570.c4549249787@nixpkgs.nixlore.dev>
In-Reply-To: <420570@nixpkgs.nixlore.dev>
References: <420570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420570#issuecomment-4549249787
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yea. In general I'd say the bug is just that the PAM session's environment overrides `--setenv`. Not clear how this should be resolved, but it's certainly a systemd issue, not a NixOS one. It could be that `Environment=` should take effect after the PAM session is initialized, but this would be a breaking change. Maybe there should be a different directive for post-PAM environment setting, like `PAMEnvironment=` or something?

> If run0 is invoked without a command to run, it will run a login shell. In this case PATH will be once again overridden, since login shells will initialize the environment, including PATH, as well.

I think this is fine. Doing this is just an inherent part of what a login shell is, and it happens with `sudo` too. I can't imagine any reasonable thing `sudo` or `run0` *could* do about this. They just invoke a login shell and then that login shell does what login shells do, and I think that's just expected behavior?
