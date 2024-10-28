From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mud: init at 1.0.1
Date: Mon, 28 Oct 2024 18:51:18 +0000
Message-ID: <350895.c2442373803@nixpkgs.nixlore.dev>
In-Reply-To: <350895@nixpkgs.nixlore.dev>
References: <350895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350895#issuecomment-2442373803
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the `python3Packages.pytestCheckHook` causes the build to fail with the following error:
```nix
error: builder for '/nix/store/jm7hdgpl2rznvkasrz3ni1sicb63q2hp-mud-1.0.1.drv' failed with exit code 5;
       last 25 log lines:
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Successfully managed to find version 1.0.1 in the output of the command /nix/store/zazps9xjm5hnc70kjy0k8xdrrxkby30b-mud-1.0.1/bin/mud --version
       >                  __
       >   __ _  __ _____/ /
       >  /  ' \/ // / _  /
       > /_/_/_/\_,_/\_,_/  
       > Jasur Sadikov <jasur@sadikoff.com>
       > https://github.com/jasursadikov/mud
       > 1.0.1
       > Finished versionCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.12.6, pytest-8.3.2, pluggy-1.5.0
       > rootdir: /build/source
       > configfile: pyproject.toml
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.01s =============================
```
It builds just fine without `python3Packages.pytestCheckHook`
