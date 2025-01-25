From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pynvml: 11.5.3 -> 12.0.0
Date: Sat, 25 Jan 2025 13:15:13 +0000
Message-ID: <375418.c2613963225@nixpkgs.nixlore.dev>
In-Reply-To: <375418@nixpkgs.nixlore.dev>
References: <375418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375418#issuecomment-2613963225
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is fine, the problem is with `programs.nix-required-mounts`, I added a hotfix to my configuration and now it works:
```console
❯ nix build --rebuild -L -I nixpkgs=flake:github:bcdarwin/nixpkgs/update-pynvml -f "<nixpkgs>" python3Packages.pynvml.tests.tester-nvmlInit.gpuCheck
test-cuda> {'gpu': [{'fb_memory_usage': {'total': 24576.0, 'free': 19569.875, 'unit': 'MiB'}}]}
```
