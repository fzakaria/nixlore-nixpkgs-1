From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: build from source
Date: Tue, 19 Dec 2023 19:23:16 +0000
Message-ID: <266313.c1863349243@nixpkgs.nixlore.dev>
In-Reply-To: <266313@nixpkgs.nixlore.dev>
References: <266313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266313#issuecomment-1863349243
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed a few build failures running nixpkgs-review:

```
error: builder for '/nix/store/b95iq8lwzr0jalia9yr55idcfw5x34z1-jedit-5.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/2g46a5apy2z689g77amhp6hixs5nqv9k-jedit5.2.0source.tar.bz2
       > source root is jEdit
       > setting SOURCE_DATE_EPOCH to timestamp 1423036057 of file jEdit/package-files/windows/jedit.launch4j.xml
       > Running phase: patchPhase
       > applying patch /nix/store/ll1wa63hy29y1cd551yjlsa9xmvnv3wf-build.xml.patch
       > patching file build.xml
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cp: missing destination file operand after 'lib/ant-contrib/'
       > Try 'cp --help' for more information.
```

```
error: builder for '/nix/store/df0hyi3h8ymwaa2r3p9b2m2q2p0fb2qc-jogl-2.4.0.drv' failed with exit code 1;
       last 10 log lines:
       >         -/build/.ant/lib
       >         -a directory added on the command line with the -lib argument
       >
       > Do not panic, this is a common problem.
       > The commonest cause is a missing JAR.
       >
       > This is not a bug; it is a configuration problem
       >
       >
       > Total time: 2 seconds
```
