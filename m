From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luv: fix `installCheckPhase` on Darwin
Date: Mon, 19 May 2025 06:40:52 +0000
Message-ID: <408569.c2889798078@nixpkgs.nixlore.dev>
In-Reply-To: <408569@nixpkgs.nixlore.dev>
References: <408569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408569#issuecomment-2889798078
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's good that only specific tests were disabled. But on my PC (x86_64-linux) there are test failures in tty and thread tests that were re-enabled here without patches.
To look at tty failures try building `luajitPackages.luv`. For other lua versions there is a "Skipped test-tty: LuaJIT FFI not found" message in the logs. That's why they don't fail.
Also there is an
```
Uncaught Error: Error: thread arg not support type 'table' at 1
stack traceback:
        [C]: in ?
```
somewhere in the 'test-thread.lua' tests.
