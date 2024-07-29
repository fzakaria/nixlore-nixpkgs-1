From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Mon, 29 Jul 2024 18:13:00 +0000
Message-ID: <324071.c2256601586@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2256601586
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>What contexts? Are we sure it's worth it?

I’ve had multiple occasions when I had to add additional checks for `canExecute` case when prototyping packages (outside of Nixpkgs) because this is the only case where an emulator _is not_ a path and contains additional arguments. This change makes it easier to work with an emulator because you can treat it as a **path**, always (if available for the given platform). For example, create symlinks and use it as a single argument in shell without relying on `IFS` splitting.

We’ll still need `if stdenv.buildPlatform.canExecute stdenv.hostPlatform then … else …` for the native case, but this increases friction during the initial development that can easily be avoided if we guarantee that `emulator` returns a path.
