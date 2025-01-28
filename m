From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: provide libuuid for the _uuid module
Date: Tue, 28 Jan 2025 02:48:05 +0000
Message-ID: <377458.c2617698759@nixpkgs.nixlore.dev>
In-Reply-To: <377458@nixpkgs.nixlore.dev>
References: <377458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377458#issuecomment-2617698759
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I misled you in Matrix chat. What's actually happening is that Popen() is called once per process, so it's not a big deal performance-wise. Actually, the in-python implementation using clock source is more performant than calling to _uuid -> libuuid. See:
```
$ cat test.py
import uuid

for i in range(1000000):
    _ = uuid.uuid1()

$ time result/bin/python test.py # <- python with _uuid
result/bin/python test.py  5.03s user 6.76s system 96% cpu 12.160 total

$ time python test.py # <- python without _uuid
python test.py  3.84s user 0.30s system 99% cpu 4.172 total
```
But: it looks like unless _uuid module is used to generate UUID, it will be marked as is_safe=unknown, as per https://docs.python.org/3/library/uuid.html#uuid.SafeUUID which may be important to users of the module if they want to guarantee uniqueness for uuid across processes (which makes sense, since clock is used as the source of "randomness" otherwise). So maybe for the sake of safety - and to align with other platforms like RHEL ~~or even Darwin nixpkgs builds~~? - we may want to still switch to libuuid. Something to think about.

(UPD: Looks like while Darwin nixpkgs build ships _uuid, the platform does not support _safe variant of the uuid_generate_time function, so it's not an example to emulate.)
