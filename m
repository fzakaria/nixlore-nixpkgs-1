From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Wed, 24 Jul 2024 12:51:09 +0000
Message-ID: <324071.c2247834274@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2247834274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. 

> I’m not really sure why emulator is a property of the platform and not a package set

Me neither. It couples `lib`, which was supposed to be quite independent, to the package set.
We're already trying to get rid of functions in platforms so that equality works, so yeah, I think you're on to something.



> `by-name` or `build-support`?

I see no reason not to use `by-name`, because it can be a proper package.

I did notice that it was had two names, `doexec` and `exec-emulator`.
I think a name like `doexec` makes it more widely applicable.
What do you think of a name like `bin-exec` or `exec-args`?
