From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Mon, 20 Nov 2023 14:30:42 +0000
Message-ID: <268727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268727
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```
nix-shell -p awscli2
```

### Build log

```
         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/pkgs/tools/admin/awscli2/default.nix:22:17:

           21|       });
           22|       urllib3 = prev.urllib3.overridePythonAttrs (prev: {
             |                 ^
           23|         format = "setuptools";

       … while calling 'overridePythonAttrs'

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/pkgs/development/interpreters/python/python-packages-base.nix:21:35:

           20|           passthru = (previousAttrs.passthru or { }) // {
           21|             overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
             |                                   ^
           22|           };

       … from call site

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/pkgs/development/interpreters/python/python-packages-base.nix:16:63:

           15|   # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
           16|   makeOverridablePythonPackage = f: lib.mirrorFunctionArgs f (origArgs:
             |                                                               ^
           17|     let

       … from call site

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/lib/customisation.nix:84:17:

           83|     in
           84|     mirrorArgs (origArgs:
             |                 ^
           85|     let

       … from call site

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/pkgs/development/interpreters/python/mk-python-derivation.nix:30:1:

           29|
           30| { name ? "${attrs.pname}-${attrs.version}"
             | ^
           31|

       error: assertion '((pyproject != null) -> (format == null))' failed

       at /nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source/pkgs/development/interpreters/python/mk-python-derivation.nix:110:1:

          109|
          110| assert (pyproject != null) -> (format == null);
             | ^
          111|
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@bhipple @davegallant @bryanasdev000 @devusb @anthonyroussel

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/00haf0fr1410xvgcqpcy6f5dahaqcv28-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268727
