From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Tue, 30 Jul 2024 09:24:39 +0000
Message-ID: <324071.c2257891885@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2257891885
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think we probably don't need to duplicate the [exec](https://skarnet.org/software/execline/exec.html) program we already have packaged — the package containing it is tiny.

@alyssais, sounds reasonable. Another motivation for a `bin-exec` program was to allow arguments starting with `-` without wrappers (see https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2247771353), but currently this won’t work for other emulators (e.g. IIRC wine doesn’t support `--`) so we might as well use execline (although it’s a bit weird that it has its own execvpe implementation).
