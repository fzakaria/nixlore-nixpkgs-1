From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 12.0.1 -> 12.1.1
Date: Tue, 27 May 2025 12:37:06 +0000
Message-ID: <411159.c2912357309@nixpkgs.nixlore.dev>
In-Reply-To: <411159@nixpkgs.nixlore.dev>
References: <411159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411159#issuecomment-2912357309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build:
```
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.1.1-py3-none-any.whl
  - tornado<=6.5.0,>=6.5.0 not satisfied by version 6.4.2
error: builder for '/nix/store/682w0cz91dmdgzzy6s91cxywk95vna9b-python3.12-mitmproxy-12.1.1.drv' failed with exit code 1;
```
We can probably just relax the dependency as there was no actual code change in the bump https://github.com/mitmproxy/mitmproxy/commit/c718ce02be71be1c38223cbb9b7475df14e49aa1
