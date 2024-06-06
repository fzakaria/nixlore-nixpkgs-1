From: "Danacus" <Danacus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keycloak
Date: Thu, 06 Jun 2024 08:19:58 +0000
Message-ID: <317418.c2151689171@nixpkgs.nixlore.dev>
In-Reply-To: <317418@nixpkgs.nixlore.dev>
References: <317418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317418#issuecomment-2151689171
X-GitHub-Login: Danacus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to understand what's going on, but it doesn't really make sense to me. I don't think 24.0.05 changes the situation.

When I build keycloak through my NixOS configuration on a different machine, it copies keycloak cache.nixos.org, but when I try to build on this machine, it builds keycloak from source and fails.

Running `nix-shell -p keycloak -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-24.05.tar.gz` or `nix-shell -p keycloak -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz` works on both machines, as it will copy from the cache.

When I run `nix-shell -p keycloak -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-24.05.tar.gz --check` on my other machine, I notice that the following:

```
checking outputs of '/nix/store/ca85xq2gi23xma760lr0c95k38rc1zxs-keycloak-24.0.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nfnd31qz0qcmkzd5vfrhkkprwj19r8hc-source
source root is source
Running phase: patchPhase
applying patch /nix/store/zl685r71wzm7l0apbdbnk03y92zj5qwh-config_vars.patch
patching file bin/kc.sh
Hunk #1 succeeded at 34 with fuzz 2 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
patching script interpreter paths in bin/kc.sh
bin/kc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
Updating the configuration and installing your custom providers, if any. Please wait.
2024-06-06 07:06:10,925 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index org.apache.tools.ant.Task: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,938 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index org.springframework.core.io.DefaultResourceLoader: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,938 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index org.springframework.core.io.ResourceLoader: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,939 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index org.springframework.core.io.Resource: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,963 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index io.mashona.logwriting.ArrayStore: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,964 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index org.apache.activemq.artemis.core.journal.RecordInfo: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,964 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index org.apache.activemq.artemis.core.journal.Journal: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,968 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index jakarta.jms.XAConnection: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,968 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index jakarta.jms.XASession: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,969 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index jakarta.jms.XAConnectionFactory: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:10,982 WARN  [io.qua.dep.ind.IndexWrapper] (build-30) Failed to index jakarta.jms.Connection: Class does not exist in ClassLoader QuarkusClassLoader:Deployment Class Loader: PROD for keycloak@22d6f11
2024-06-06 07:06:12,660 INFO  [io.qua.dep.QuarkusAugmentor] (main) Quarkus augmentation completed in 3761ms
Server configuration updated and persisted. Run the following command to review the configuration:

        kc.sh show-config

Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4
checking for references to /build/ in /nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4...
patching script interpreter paths in /nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4
/nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4/bin/federation-sssd-setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
/nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4/bin/kc.sh.orig: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
/nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4/bin/kcadm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
/nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4/bin/kcreg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4/lib /nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4/bin
error: derivation '/nix/store/ca85xq2gi23xma760lr0c95k38rc1zxs-keycloak-24.0.4.drv' may not be deterministic: output '/nix/store/v5kacj33gix24acf1lx2yn4k0asbif1b-keycloak-24.0.4' differs
```

Although building from source does succeed on this other machine, the build does not appear to be reproducible.

Running the same command on the machine mentioned in this issue gives me the following:

```
checking outputs of '/nix/store/ca85xq2gi23xma760lr0c95k38rc1zxs-keycloak-24.0.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nfnd31qz0qcmkzd5vfrhkkprwj19r8hc-source
source root is source
Running phase: patchPhase
applying patch /nix/store/zl685r71wzm7l0apbdbnk03y92zj5qwh-config_vars.patch
patching file bin/kc.sh
Hunk #1 succeeded at 34 with fuzz 2 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
patching script interpreter paths in bin/kc.sh
bin/kc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/sh"
Updating the configuration and installing your custom providers, if any. Please wait.
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fffdc38ed7c (sent by kill), pid=45, tid=142
#
# JRE version: OpenJDK Runtime Environment (21.0+35) (build 21+35-nixos)
# Java VM: OpenJDK 64-Bit Server VM (21+35-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, parallel gc, linux-amd64)
# Problematic frame:
# J 2379 c2 java.util.zip.ZipFile.getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry; java.base@21 (59 bytes) @ 0x00007fffdc38ed7c [0x00007fffdc38eac0+0x00000000000002bc]
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/ky1hi6jw9nx3a7d7s1842dv5662w1lp3-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /build/source/core.45)
#
# An error report file with more information is saved as:
# /build/source/hs_err_pid45.log
[15.221s][warning][os] Loading hsdis library failed
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
#
/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1592:    45 Aborted                 (core dumped) bin/kc.sh build
error: boost::bad_format_string: format-string is ill-formed
```

The same happens when building 24.0.5 from the master branch.
