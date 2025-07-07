From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: verapdf
Date: Mon, 07 Jul 2025 13:33:46 +0000
Message-ID: <423208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423208
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

As stated in commit 3aed458 one of the *output* hashes has again changed:

Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/f2ldrsrgs67ql834siickpax1zsmqbr7-verapdf-1.26.4-maven-deps.drv':
         specified: sha256-VXivLGt440MfloWedtQlGukuZk0yui1QhjrpXGNNzqY=
            got:    sha256-yOOZAK8yL2PrCFPLUmXVuVQBpsgcP7q91GlF667zLBI=
error: 1 dependencies of derivation '/nix/store/lwmyx9aakqrs0hshbjf35igw4n3mq5vx-verapdf-1.26.4.drv' failed to build

Is this a determinism issue?

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/297664282

### Relevant log output

```console
Downloading from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/1.4.7/plexus-utils-1.4.7.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/felix/org.apache.felix.bundlerepository/1.6.2/org.apache.felix.bundlerepository-1.6.2.jar (151 kB at 2.0 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-archiver/1.0-alpha-7/plexus-archiver-1.0-alpha-7.jar (142 kB at 1.7 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/osgi/org.osgi.core/4.1.0/org.osgi.core-4.1.0.jar (163 kB at 1.8 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-utils/1.4.7/plexus-utils-1.4.7.jar (203 kB at 1.5 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/biz/aQute/bndlib/0.0.357/bndlib-0.0.357.jar (279 kB at 2.0 MB/s)
[WARNING] Artifact: org.verapdf.apps:pdfbox-apps:jar:1.26.0 references the same file as the assembly destination file. Moving it to a temporary location for inclusion.
[INFO] Building jar: /build/source/pdfbox-apps/target/pdfbox-apps-1.26.0.jar
[WARNING] Configuration option 'appendAssemblyId' is set to false.
Instead of attaching the assembly file: /build/source/pdfbox-apps/target/pdfbox-apps-1.26.0.jar, it will become the file for main project artifact.
NOTE: If multiple descriptors or descriptor-formats are provided for this project, the value of this file will be non-deterministic!
[WARNING] Replacing pre-existing project main-artifact file: /build/source/pdfbox-apps/target/archive-tmp/pdfbox-apps-1.26.0.jar
with assembly file: /build/source/pdfbox-apps/target/pdfbox-apps-1.26.0.jar
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Summary for veraPDF PDF/A Validation Applications 1.26.0:
[INFO] 
[INFO] veraPDF PDF/A Validation Applications .............. SUCCESS [  1.374 s]
[INFO] VeraPDF Library GUI ................................ SUCCESS [  9.783 s]
[INFO] veraPDF Greenfield Applications .................... SUCCESS [ 26.210 s]
[INFO] veraPDF PDF Box Applications ....................... SUCCESS [  5.834 s]
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  43.657 s
[INFO] Finished at: 2025-07-07T13:15:13Z
[INFO] ------------------------------------------------------------------------
buildPhase completed in 44 seconds
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/f2ldrsrgs67ql834siickpax1zsmqbr7-verapdf-1.26.4-maven-deps.drv':
         specified: sha256-VXivLGt440MfloWedtQlGukuZk0yui1QhjrpXGNNzqY=
            got:    sha256-yOOZAK8yL2PrCFPLUmXVuVQBpsgcP7q91GlF667zLBI=
error: 1 dependencies of derivation '/nix/store/lwmyx9aakqrs0hshbjf35igw4n3mq5vx-verapdf-1.26.4.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 25.05 (Warbler), 25.05.20250525.7c43f08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/nix/store/vj980b72z6zb0yg6v0a7nzc9rcww3jmn-source`



### Notify maintainers

@mohe2015 @kilianar: I have no clue why this happens with *output*...

Just FYI there is a new version as well.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423208
