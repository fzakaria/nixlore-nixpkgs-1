From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Fri, 12 Jan 2024 19:43:54 +0000
Message-ID: <279879.c1889857392@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1889857392
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is some changes in `master`, and this is why the branch was working fine but `nixpkgs-review` doesn't (since `nixpkgs-review` merges `master` in the branch before building).

I added `pythonRelaxDepsHook` in `dploot` and now its build is working again. However now I am now getting a strange issue while building `netexec` itself:

```
       last 10 log lines:
       > adding 'pywerview-0.6.dist-info/top_level.txt'
       > adding 'pywerview-0.6.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built pywerview-0.6-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pywerview-0.6-py3-none-any.whl
       >   - impacket>=0.9.22 not satisfied by version 0.12.0.dev1
```

For some reason `pywerview` can't be build with the custom `impacket` even if it technically fits its version requirements. I even tried to add `pythonRelaxDepsHook` inside `pywerview` override in `netexec`, but the error continues.
