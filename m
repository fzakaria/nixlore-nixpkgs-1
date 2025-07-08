From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-review: Crash when using `--systems i686-linux`
Date: Tue, 08 Jul 2025 11:55:31 +0000
Message-ID: <423457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423457
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If you try to run `nixpkgs-review` with  `--systems i686-linux`, then it will crash with an evaluation error.

### Steps to reproduce

1. Make sure that you have a copy of the Nixpkgs repository on your system.

1. Change directory into your local copy of the Nixpkgs repository by running this command:

    ```bash
    cd <path to nixpkgs>
    ```
1. Make sure that you’re on Nixpkgs’s `nixos-unstable` branch by running this command:

    ```bash
    git checkout nixos-unstable
    ```
1. Run this command:

    ```bash
    nix-shell -p '(import ./. { }).nixpkgs-review' --run 'nixpkgs-review rev --no-shell --systems i686-linux HEAD'
    ```
### Expected behaviour

`nixpkgs-review` finishes successfully.

### Screenshots

_No response_

### Relevant log output
```console
bash-5.2$ cd '/home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/repo'
bash-5.2$ git checkout nixos-unstable
Already on 'nixos-unstable'
Your branch is up to date with 'upstream/nixos-unstable'.
bash-5.2$ nix-shell -p '(import ./. { }).nixpkgs-review' --run 'nixpkgs-review rev --no-shell --systems i686-linux HEAD'
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 19, done.
remote: Counting objects: 100% (13/13), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 19 (delta 8), reused 8 (delta 8), pack-reused 6 (from 1)
Unpacking objects: 100% (19/19), 30.42 KiB | 2.53 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   da0cdc2ab7b8..8f855123cd4d  master     -> refs/nixpkgs-review/0
$ git worktree add /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs 8f855123cd4db58d74cde6ad28842df2c822ffe5
Preparing worktree (detached HEAD 8f855123cd4d)
Updating files: 100% (48648/48648), done.
HEAD is now at 8f855123cd4d balsa: 2.6.4 -> 2.6.5, modernize (#420401)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system i686-linux -f <nixpkgs> --nix-path nixpkgs=/home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-21690-0/tmpxwyghh3j -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while evaluating the attribute 'notion-app'

       … while evaluating the 'name' attribute of a derivation

       … from call site
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:486:15:
          485|               in
          486|               lib.strings.sanitizeDerivationName (
             |               ^
          487|                 if attrs ? name then

       … while calling anonymous lambda
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/strings.nix:2931:5:
         2930|     in
         2931|     string:
             |     ^
         2932|     # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/strings.nix:2933:5:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2934|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/strings.nix:2933:35:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2934|       unsafeDiscardStringContext string

       … in the argument of the not operator
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/strings.nix:2933:28:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2934|       unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/strings.nix:2933:28:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2934|       unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/strings.nix:2933:8:
         2932|     # First detect the common case of already valid strings, to speed those up
         2933|     if stringLength string <= 207 && okRegex string != null then
             |        ^
         2934|       unsafeDiscardStringContext string

       … in the condition of the assert statement
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:491:19:
          490|                   # we cannot coerce null to a string below
          491|                   assert assertMsg (
             |                   ^
          492|                     attrs ? version && attrs.version != null

       … from call site
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:491:26:
          490|                   # we cannot coerce null to a string below
          491|                   assert assertMsg (
             |                          ^
          492|                     attrs ? version && attrs.version != null

       … while calling 'assertMsg'
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                     ^
           51|

       … in the left operand of the OR (||) operator
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/lib/asserts.nix:50:31:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                               ^
           51|

       … in the right operand of the AND (&&) operator
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:492:37:
          491|                   assert assertMsg (
          492|                     attrs ? version && attrs.version != null
             |                                     ^
          493|                   ) "The `version` attribute cannot be null.";

       … while evaluating the attribute 'version'
         at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/pkgs/by-name/no/notion-app/package.nix:12:3:
           11|   pname = "notion-app";
           12|   version = info.version;
             |   ^
           13|

       error: attribute 'i686-darwin' missing
       at /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs/pkgs/by-name/no/notion-app/package.nix:8:10:
            7| let
            8|   info = (lib.importJSON ./info.json)."${stdenvNoCC.hostPlatform.parsed.cpu.name}-darwin";
             |          ^
            9| in
$ git worktree remove -f /home/jayman/.cache/nixpkgs-review/rev-1fd8bada0b6117e6c7eb54aad5813023eed37ccb-2/nixpkgs
Traceback (most recent call last):
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/__init__.py", line 11, in main
    cli.main(command, args)
    ~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/cli/__init__.py", line 354, in main
    return cast(str, args.func(args))
                     ~~~~~~~~~^^^^^^
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/cli/rev.py", line 14, in rev_command
    return review_local_revision(
        f"rev-{commit}",
    ...<4 lines>...
        print_result=args.print_result,
    )
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 813, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged, print_result)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 466, in review_commit
    self.build_commit(branch_rev, reviewed_commit, staged),
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 245, in build_commit
    base_packages: dict[System, list[Package]] = list_packages(
                                                 ~~~~~~~~~~~~~^
        self.builddir.nix_path,
        ^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
        n_threads=self.num_parallel_evals,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 583, in list_packages
    results[system] = future.result()
                      ~~~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/y7aqqf54nrqypykyr7i35iv1mnffwg9b-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/review.py", line 556, in _list_packages_system
    raise NixpkgsReviewError(msg)
nixpkgs_review.errors.NixpkgsReviewError: Failed to list packages: nix-env failed with exit code 1
bash-5.2$
```
### Additional context

[I had originally reported this as a `nixpkgs-review` bug](https://github.com/Mic92/nixpkgs-review/issues/456), but it looks like this is actually a Nixpkgs bug.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.804936.a676066377a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zlc6g9gnww4c7ab6pyl16abql29wi3df-nixos-25.05/nixos`

### Notify maintainers

- @figsoda
- @Mic92

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423457
