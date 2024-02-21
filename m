From: "atl-nick" <atl-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corretto build fails on macos
Date: Wed, 21 Feb 2024 02:53:51 +0000
Message-ID: <290341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290341
X-GitHub-Login: atl-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
corretto{11,17,19} doesn't build correctly on macos.

### Steps To Reproduce
Steps to reproduce the behavior:
```sh
nix-shell -p corretto11
```

### Expected behavior
Expect a shell with `corretto11` installed.

### Screenshots
```
❯ nix-shell -p corretto11
warning: Nix search path entry '/Users/ncox3/.nixpkgs/darwin-configuration.nix' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/l7wf285zpza83672lc1dc425zs4930sq-corretto-11.0.20.9.1.drv
building '/nix/store/l7wf285zpza83672lc1dc425zs4930sq-corretto-11.0.20.9.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/mnny7ac1frjsz95by0xmgy3rphrda9aj-source
source root is source
unpackPhase completed in 32 seconds
Running phase: patchPhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'installers/mac/tar/build.gradle')
substituteStream(): WARNING: pattern workingDir\ \'/usr/bin\' doesn't match anything in file 'installers/mac/pkg/build.gradle'
substituteStream(): WARNING: pattern workingDir\ \'/usr/bin\' doesn't match anything in file 'installers/linux/alpine/tar/build.gradle'
substituteStream(): WARNING: pattern workingDir\ \'/usr/bin\' doesn't match anything in file 'installers/linux/al2/spec/build.gradle'
substituteStream(): WARNING: pattern workingDir\ \'/usr/bin\' doesn't match anything in file 'installers/windows/zip/build.gradle'
substituteStream(): WARNING: pattern command\ +=\ archSpecificFlags doesn't match anything in file 'installers/mac/tar/build.gradle'
substituteStream(): WARNING: pattern command\ +=\ archSpecificFlags doesn't match anything in file 'installers/mac/pkg/build.gradle'
substituteStream(): WARNING: pattern command\ +=\ archSpecificFlags doesn't match anything in file 'installers/linux/alpine/tar/build.gradle'
substituteStream(): WARNING: pattern command\ +=\ archSpecificFlags doesn't match anything in file 'installers/linux/al2/spec/build.gradle'
substituteStream(): WARNING: pattern command\ +=\ archSpecificFlags doesn't match anything in file 'installers/windows/zip/build.gradle'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.guess
Running phase: buildPhase

FAILURE: Build failed with an exception.

* What went wrong:
Gradle could not start your build.
> Could not initialize native services.
   > Failed to load native library 'libnative-platform.dylib' for Mac OS X aarch64.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org
error: builder for '/nix/store/l7wf285zpza83672lc1dc425zs4930sq-corretto-11.0.20.9.1.drv' failed with exit code 1;
       last 10 log lines:
       > Gradle could not start your build.
       > > Could not initialize native services.
       >    > Failed to load native library 'libnative-platform.dylib' for Mac OS X aarch64.
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       >
       > * Get more help at https://help.gradle.org
       For full logs, run 'nix log /nix/store/l7wf285zpza83672lc1dc425zs4930sq-corretto-11.0.20.9.1.drv'.
```

### Additional context

I tried setting `GRADLE_USER_HOME` to a temp directory via `export GRADLE_USER_HOME=$(mktemp -d)` but then I get a different error, `Cannot locate tasks that match ':installers:mac:tar:packageBuildResults' as task 'packageBuildResults' not found in project ':installers:mac:tar'.` This also makes sense because the corresponding task doesn't exist in the [gradle file](https://github.com/corretto/corretto-11/blob/develop/installers/mac/tar/build.gradle).

### Notify maintainers

@rollf 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/ncox3/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290341
