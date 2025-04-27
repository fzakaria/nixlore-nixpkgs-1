From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC tests failing on `aarch64-linux`
Date: Sun, 27 Apr 2025 07:22:21 +0000
Message-ID: <401485.c2833258085@nixpkgs.nixlore.dev>
In-Reply-To: <401485@nixpkgs.nixlore.dev>
References: <401485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401485#issuecomment-2833258085
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I execute `print(machine.execute('su - alice "DISPLAY=:1 glxinfo | grep OpenGL"')[1])` from the NixOS test, I get the following output on `x86_64-linux`:

```
machine: must succeed: pkill cosmic-term
(finished: must succeed: pkill cosmic-term, in 0.07 seconds)
(finished: subtest: Launch applications, in 28.04 seconds)
machine # [   56.631340] su[2197]: Successful su for alice by root
machine # [   56.656633] su[2197]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   56.794273] systemd[1]: systemd-localed.service: Deactivated successfully.
machine # [   56.899265] su[2197]: pam_unix(su:session): session closed for user alice
OpenGL vendor string: Mesa
OpenGL renderer string: llvmpipe (LLVM 19.1.7, 256 bits)
OpenGL core profile version string: 4.5 (Core Profile) Mesa 25.0.4
OpenGL core profile shading language version string: 4.50
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 4.5 (Compatibility Profile) Mesa 25.0.4
OpenGL shading language version string: 4.50
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.2 Mesa 25.0.4
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
OpenGL ES profile extensions:

machine: must succeed: pkill -9 -u alice
(finished: must succeed: pkill -9 -u alice, in 0.07 seconds)
machine: must succeed: echo 'test completed succeessfully' > /cosmic
```

But I get no output on `aarch64-linux`. Maybe we need to figure out how to enable rendering with `llvmpipe`.
