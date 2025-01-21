From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] khoj: 1.0.1 -> 1.20.2
Date: Tue, 21 Jan 2025 16:34:53 +0000
Message-ID: <333664.c2605216972@nixpkgs.nixlore.dev>
In-Reply-To: <333664@nixpkgs.nixlore.dev>
References: <333664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333664#issuecomment-2605216972
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry for the delay.

Here are the next steps I think.
- I'm getting a build failure on magika with the following
  > buildPhase completed in 1 minutes 1 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for magika-0.5.1-py3-none-any.whl
       >   - numpy<2.0,>=1.26 not satisfied by version 2.2.0
       For full logs, run 'nix log /nix/store/sf776kx2n9kvcaj3crnzkkwqaafjfdwy-python3.12-magika-0.5.1.drv'.
This should be just a dependency change
- django-unfold needs to be packaged, I'm hoping it won't be too hard
- The one hard thing that needs to be packaged is llama-cpp-python, this is where we are going to struggle I think.

Happy to help merge any PR that you are interested in making. I would say, let's make dependencies PR separate to this one to get them merged faster.
I'm going to check a bit how to try to package llama-cpp-python (if you have ideas already let me know).
