From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyinfra: test_put_file_sudo fails
Date: Fri, 19 Dec 2025 12:40:51 +0000
Message-ID: <418447.c3674941118@nixpkgs.nixlore.dev>
In-Reply-To: <418447@nixpkgs.nixlore.dev>
References: <418447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418447#issuecomment-3674941118
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix in pyinfra seems to have landed and there also is a newer release.  Meanwhile in nixpkgs we have paramiko 4 and pyinfra seems not to be compatible with that (yet).  Currently building pyinfra with `nix build nixpkgs#pyinfra` fails, the log ends in
~~~
...
Successfully built pyinfra-3.4.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyinfra-3.4.1-py2.py3-none-any.whl
  - paramiko<4,>=2.7 not satisfied by version 4.0.0
~~~

I tried to just update pyinfra to 3.5.3 in nixpkgs but then it requires testgen which is not jet packaged in nixpkgs and when packaging that it needed an older version of rick than is present in nixpkgs. Then I felt unmotivated.

-----

I am not sure of this issue could be closed as we are now looking at a different kind of build failure. @azizk @totoroot, thoughts?
