From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit leaking dependencies in PATH and PYTHONPATH
Date: Fri, 11 Apr 2025 16:34:20 +0000
Message-ID: <369860.c2797419856@nixpkgs.nixlore.dev>
In-Reply-To: <369860@nixpkgs.nixlore.dev>
References: <369860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369860#issuecomment-2797419856
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dived more into the issue and believe that I understood the actual problem by now. Just ensure that we are on the same page: Even with my suggested fix, pre-commit system hooks will use pre-commit's python version if the hook relies on an environment lookup, right?

But given that pre-commit is installed through Nix, it is straightforward to install also the dependencies for system hooks through Nix, implying that they are isolated and do not rely on an environment lookup. So as long as you install all dependencies through Nix, my fix prevents any leakage into PATH or PYTHONPATH while keeping internal hooks intact, right?
