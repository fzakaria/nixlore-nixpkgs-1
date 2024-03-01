From: "Sanskarzz" <Sanskarzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Fri, 01 Mar 2024 05:44:19 +0000
Message-ID: <292144.c1972551624@nixpkgs.nixlore.dev>
In-Reply-To: <292144@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#issuecomment-1972551624
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I'm quite busy busy in travelling so i while be solving and discussing this error tomorrow .
 when run above command the error where little different i thing in your system you don't have installed any kubernetes cluster . chainsaw needs .kubeconfig file
``` 
 sanskar@sanskar-HP-Laptop-15s-du1xxx:~/nixpkgs$ nix --extra-experimental-features nix-command --extra-experimental-features flakes run nixpkgs#nixpkgs-review -- pr --print-result 292144
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/292144/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   c932ac9d742b..469c3281a93b  master     -> refs/nixpkgs-review/0
$ git worktree add /home/sanskar/.cache/nixpkgs-review/pr-292144-1/nixpkgs 469c3281a93ba8f96fad9a790dd31cffb628937d
Preparing worktree (detached HEAD 469c3281a93b)
Updating files: 100% (40219/40219), done.
HEAD is now at 469c3281a93b Merge pull request #292455 from r-ryantm/auto-update/vintagestory
$ git merge --no-commit --no-ff a2f82f3c7290a4121815636ce0381ad322aa89f3
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/sanskar/.cache/nixpkgs-review/pr-292144-1/nixpkgs nixpkgs-overlays=/tmp/tmplmtdyjfh --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/sanskar/.cache/nixpkgs-review/pr-292144-1/build.nix
error: builder for '/nix/store/5978ipvipk5ffp2dnkpprn2wcxqdd78i-kyverno-chainsaw-0.1.7.drv' failed with exit code 1;
       last 25 log lines:
       >         command_test.go:170:
       >                   Error Trace:    /build/source/pkg/commands/test/command_test.go:170
       >                    Error:          Not equal:
       >                                     expected: "Version: ---\nLoading default configuration...\n- Using test file: custom-test.yaml\n- TestDirs [.]\n- SkipDelete false\n- FailFast false\n- ReportFormat 'XML'\n- ReportName 'foo'\n- Namespace 'bar'\n- FullName true\n- IncludeTestRegex '^.*$'\n- ExcludeTestRegex '^.*$'\n- ApplyTimeout 1m40s\n- AssertTimeout 1m40s\n- CleanupTimeout 1m40s\n- DeleteTimeout 1m40s\n- ErrorTimeout 1m40s\n- ExecTimeout 1m40s\n- Parallel 24\n- RepeatCount 12\n- ForceTerminationGracePeriod 5s\n- NoCluster false\nLoading tests...\nLoading values...\nRunning tests...\nTests Summary...\n- Passed  tests 0\n- Failed  tests 0\n- Skipped tests 0\nDone.\n"
       >                              actual  : "Version: v0.1.7\nLoading default configuration...\n- Using test file: custom-test.yaml\n- TestDirs [.]\n- SkipDelete false\n- FailFast false\n- ReportFormat 'XML'\n- ReportName 'foo'\n- Namespace 'bar'\n- FullName true\n- IncludeTestRegex '^.*$'\n- ExcludeTestRegex '^.*$'\n- ApplyTimeout 1m40s\n- AssertTimeout 1m40s\n- CleanupTimeout 1m40s\n- DeleteTimeout 1m40s\n- ErrorTimeout 1m40s\n- ExecTimeout 1m40s\n- Parallel 24\n- RepeatCount 12\n- ForceTerminationGracePeriod 5s\n- NoCluster false\nLoading tests...\nLoading values...\nRunning tests...\n"
       >
       >                                    Diff:
       >                                  --- Expected
       >                                   +++ Actual
       >                                     @@ -1,2 +1,2 @@
       >                                -Version: ---
       >                                  +Version: v0.1.7
       >                                Loading default configuration...
       >                              @@ -25,7 +25,2 @@
       >                               Running tests...
       >                              -Tests Summary...
       >                              -- Passed  tests 0
       >                                     -- Failed  tests 0
       >                                     -- Skipped tests 0
       >                                     -Done.
       >
       >                Test:           TestChainsawCommand/all_flags
       > FAIL
       > FAIL       github.com/kyverno/chainsaw/pkg/commands/test   0.363s
       > FAIL
       For full logs, run 'nix-store -l /nix/store/5978ipvipk5ffp2dnkpprn2wcxqdd78i-kyverno-chainsaw-0.1.7.drv'.
error: 1 dependencies of derivation '/nix/store/23hy6r508cp48x978vw4nxa0dmax2vrp-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/292144

1 package failed to build:
kyverno-chainsaw

warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Couldn't resolve host name (6); retrying in 299 ms
warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Couldn't resolve host name (6); retrying in 608 ms
warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Couldn't resolve host name (6); retrying in 1297 ms
warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': Couldn't resolve host name (6); retrying in 2466 ms
warning: unable to download 'https://cache.nixos.org/nix-cache-info': Couldn't resolve host name (6)
Result of `nixpkgs-review pr 292144` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
<details>
  <summary>1 package failed to build:</summary>
  <ul>
    <li>kyverno-chainsaw</li>
  </ul>
</details>

$ /nix/store/62fm7r6175k2bgvhc19hn9bdhw90wa3n-nix-2.18.1/bin/nix-shell /home/sanskar/.cache/nixpkgs-review/pr-292144-1/shell.nix --nix-path nixpkgs=/home/sanskar/.cache/nixpkgs-review/pr-292144-1/nixpkgs nixpkgs-overlays=/tmp/tmplmtdyjfh
warning: error: unable to download 'https://cache.nixos.org/vmgwn3xsbyj860z2bazvg4n10c4kp3xk.narinfo': Couldn't resolve host name (6); retrying in 316 ms
warning: error: unable to download 'https://cache.nixos.org/vmgwn3xsbyj860z2bazvg4n10c4kp3xk.narinfo': Couldn't resolve host name (6); retrying in 617 ms
warning: error: unable to download 'https://cache.nixos.org/vmgwn3xsbyj860z2bazvg4n10c4kp3xk.narinfo': Couldn't resolve host name (6); retrying in 1097 ms
warning: error: unable to download 'https://cache.nixos.org/vmgwn3xsbyj860z2bazvg4n10c4kp3xk.narinfo': Couldn't resolve host name (6); retrying in 2490 ms
error: unable to download 'https://cache.nixos.org/vmgwn3xsbyj860z2bazvg4n10c4kp3xk.narinfo': Couldn't resolve host name (6)
$ git worktree remove -f /home/sanskar/.cache/nixpkgs-review/pr-292144-1/nixpkgs`
```
