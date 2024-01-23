From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restore ability to chown in fakeRootCommands for dockerTools.buildLayeredImage
Date: Tue, 23 Jan 2024 20:26:49 +0000
Message-ID: <283300.c1906864825@nixpkgs.nixlore.dev>
In-Reply-To: <283300@nixpkgs.nixlore.dev>
References: <283300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283300#issuecomment-1906864825
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't imagine it's related, but the test for "compilation of all packages that depend on this change" command failed for me with a nix attribute error (`builtins.groupby missing`):

nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
<pre>
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
these 6 paths will be fetched (3.25 MiB download, 15.26 MiB unpacked):
  /nix/store/giw2hw3bcq6zpp3846ssdck874kzz147-boehm-gc-8.0.6
  /nix/store/yld4ah5rmamdx845g6w4117a7gxbyand-libcpuid-0.5.1
  /nix/store/yvq24q78asm869i98mv10mlcn154ri10-lowdown-0.10.0-lib
  /nix/store/w9szvcpr83s3sgcyshf2acg1939d1yhq-nix-2.4
  /nix/store/7glr6aw05mqs3wz1sbjll3d8xc3dadkl-nix-2.4-man
  /nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3
copying path '/nix/store/giw2hw3bcq6zpp3846ssdck874kzz147-boehm-gc-8.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7glr6aw05mqs3wz1sbjll3d8xc3dadkl-nix-2.4-man' from 'https://cache.nixos.org'...
copying path '/nix/store/yld4ah5rmamdx845g6w4117a7gxbyand-libcpuid-0.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yvq24q78asm869i98mv10mlcn154ri10-lowdown-0.10.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/w9szvcpr83s3sgcyshf2acg1939d1yhq-nix-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 4416946, done.
remote: Counting objects: 100% (4265641/4265641), done.
remote: Compressing objects: 100% (998644/998644), done.
remote: Total 4191846 (delta 2948282), reused 4166354 (delta 2927114), pack-reused 0
Receiving objects: 100% (4191846/4191846), 3.38 GiB | 5.73 MiB/s, done.
Resolving deltas: 100% (2948282/2948282), completed with 12925 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs 3624e2d44e62306c23cec6e4bd558dbc6822eeb5
Preparing worktree (detached HEAD 3624e2d44e62)
Updating files: 100% (39184/39184), done.
HEAD is now at 3624e2d44e62 Merge pull request #283281 from r-ryantm/auto-update/rdma-core
$ nix-env --option system x86_64-linux -f /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs -qaP --xml --out-path --show-trace
error: attribute 'groupBy' missing

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:88:8:

           87|       (lists.flatten)
           88|       (builtins.groupBy (p: lib.versions.majorMinor p.version))
             |        ^
           89|       (builtins.mapAttrs (_: builtins.sort preferable))

       … while evaluating anonymous lambda

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/trivial.nix:73:30:

           72|   */
           73|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
           74|

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:84:17:

           83|   # perSystemReleases :: List Package
           84|   allReleases = lib.pipe releaseSets
             |                 ^
           85|     [

       … while evaluating 'extension'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:111:12:

          110|   extension =
          111|     final: _:
             |            ^
          112|     let

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:263:22:

          262|     f: g: final: prev:
          263|       let fApplied = f final prev;
             |                      ^
          264|           prev' = prev // fApplied;

       … while evaluating 'composeExtensions'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:262:18:

          261|   composeExtensions =
          262|     f: g: final: prev:
             |                  ^
          263|       let fApplied = f final prev;

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:265:22:

          264|           prev' = prev // fApplied;
          265|       in fApplied // g final prev';
             |                      ^
          266|

       … while evaluating 'composeExtensions'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:262:18:

          261|   composeExtensions =
          262|     f: g: final: prev:
             |                  ^
          263|       let fApplied = f final prev;

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:265:22:

          264|           prev' = prev // fApplied;
          265|       in fApplied // g final prev';
             |                      ^
          266|

       … while evaluating 'composeExtensions'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:262:18:

          261|   composeExtensions =
          262|     f: g: final: prev:
             |                  ^
          263|       let fApplied = f final prev;

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:265:22:

          264|           prev' = prev // fApplied;
          265|       in fApplied // g final prev';
             |                      ^
          266|

       … while evaluating 'composeExtensions'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:262:18:

          261|   composeExtensions =
          262|     f: g: final: prev:
             |                  ^
          263|       let fApplied = f final prev;

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:253:15:

          252|       in
          253|       prev // overlay final prev
             |               ^
          254|     );

       … while evaluating 'extends'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/fixed-points.nix:249:7:

          248|     (
          249|       final:
             |       ^
          250|       let

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:322:16:

          321|   makeScope = newScope: f:
          322|     let self = f self // {
             |                ^
          323|           newScope = scope: newScope (self // scope);

       … while evaluating 'makeScope'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:321:25:

          320|   */
          321|   makeScope = newScope: f:
             |                         ^
          322|     let self = f self // {

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/top-level/cuda-packages.nix:113:18:

          112|
          113|   cudaPackages = customisation.makeScope newScope (
             |                  ^
          114|     fixedPoints.extends composedExtension passthruFunction

       … while evaluating anonymous lambda

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/top-level/cuda-packages.nix:23:1:

           22| # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
           23| {
             | ^
           24|   callPackage,

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:98:16:

           97|     let
           98|       result = f origArgs;
             |                ^
           99|

       … while evaluating anonymous lambda

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:96:17:

           95|     in
           96|     mirrorArgs (origArgs:
             |                 ^
           97|     let

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:205:13:

          204|     in if missingArgs == {}
          205|        then makeOverridable f allArgs
             |             ^
          206|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating 'callPackageWith'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:153:35:

          152|   */
          153|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          154|     let

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/top-level/all-packages.nix:7312:23:

         7311|   cudaPackages_12_1 = callPackage ./cuda-packages.nix { cudaVersion = "12.1"; };
         7312|   cudaPackages_12_2 = callPackage ./cuda-packages.nix { cudaVersion = "12.2"; };
             |                       ^
         7313|   cudaPackages_12_3 = callPackage ./cuda-packages.nix { cudaVersion = "12.3"; };

       … while evaluating 'recurseIntoAttrs'

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/attrsets.nix:1169:5:

         1168|     # An attribute set to scan for derivations.
         1169|     attrs:
             |     ^
         1170|     attrs // { recurseForDerivations = true; };

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/top-level/all-packages.nix:7320:18:

         7319|
         7320|   cudaPackages = recurseIntoAttrs cudaPackages_12;
             |                  ^
         7321|

       … while evaluating anonymous lambda

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/applications/science/misc/colmap/default.nix:1:1:

            1| { mkDerivation, lib, fetchFromGitHub, cmake, boost179, ceres-solver, eigen,
             | ^
            2|   freeimage, glog, libGLU, glew, qtbase,

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:98:16:

           97|     let
           98|       result = f origArgs;
             |                ^
           99|

       … while evaluating anonymous lambda

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:96:17:

           95|     in
           96|     mirrorArgs (origArgs:
             |                 ^
           97|     let

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:104:43:

          103|       # Re-call the function but with different arguments
          104|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          105|       # Change the result of the function call by applying g to it

       … while evaluating anonymous lambda

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/lib/customisation.nix:104:34:

          103|       # Re-call the function but with different arguments
          104|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                  ^
          105|       # Change the result of the function call by applying g to it

       … from call site

       at /home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs/pkgs/top-level/all-packages.nix:15567:20:

        15566|   colmap = libsForQt5.callPackage ../applications/science/misc/colmap { inherit (config) cudaSupport; };
        15567|   colmapWithCuda = colmap.override { cudaSupport = true; };
             |                    ^
        15568|
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/cli/__init__.py", line 270, in main
    return cast(str, args.func(args))
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/cli/rev.py", line 12, in rev_command
    return review_local_revision(f"rev-{commit}", args, commit)
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 489, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged)
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 265, in review_commit
    self.start_review(self.build_commit(branch_rev, reviewed_commit, staged), path)
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 162, in build_commit
    base_packages = list_packages(str(self.worktree_dir()), self.system)
  File "/nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 332, in list_packages
    subprocess.run(cmd, stdout=tmp, check=True)
  File "/nix/store/wl02plhc6zf84m6x9984l42wnnnbly5m-python3-3.9.6/lib/python3.9/subprocess.py", line 528, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-env', '--option', 'system', 'x86_64-linux', '-f', '/home/matthew/.cache/nixpkgs-review/rev-d538fefb62a2dc0e40235606bb02615b47d02583/nixpkgs', '-qaP', '--xml', '--out-path', '--show-trace']' returned non-zero exit status 1.

</pre>
