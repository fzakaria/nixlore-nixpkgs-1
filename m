From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pynvml: 11.5.3 -> 12.0.0
Date: Fri, 24 Jan 2025 10:09:09 +0000
Message-ID: <375418.c2612146525@nixpkgs.nixlore.dev>
In-Reply-To: <375418@nixpkgs.nixlore.dev>
References: <375418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375418#issuecomment-2612146525
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I'm seeing this as well, but the fault is with the hook, not the package:
```
$ nom build -I nixpkgs=flake:github:bcdarwin/nixpkgs/update-pynvml -f "<nixpkgs>" python3Packages.pynvml.tests.tester-nvmlInit.gpuCheck
...
       > pynvml.NVMLError_Uninitialized: Uninitialized
...
$ nix run -I nixpkgs=flake:github:bcdarwin/nixpkgs/update-pynvml -f "<nixpkgs>" python3Packages.pynvml.tests.tester-nvmlInit
{'gpu': [{'fb_memory_usage': {'total': 24576.0, 'free': 19530.0625, 'unit': 'MiB'}}]}
```
