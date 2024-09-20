From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 20 Sep 2024 11:18:34 +0000
Message-ID: <339197.c2363495060@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2363495060
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I adressed your concerns. The `versionCheckHook` fails. I somehow need to provide the env var `HOME` or `NXF_HOME` (see [docs](https://www.nextflow.io/docs/latest/config.html), or [here](https://github.com/nextflow-io/nextflow/blob/33fab52d0c3080277a11090bad9d9f84932b21c6/nextflow#L20)). This is not possible IMHO with the hook. I tested setting up preVersionHook but the `env` anyway looses all environment variables. `nextflow` does not have another way other than using an env var. I don't see a mean to use the hook right now. Let me know what you think.

EDIT:
```bash
❯ env --chdir=/ --argv0=nextflow --ignore-environment /nix/store/2dhvjd654ymb2n7fwm4lfw5jgnianpdd-nextflow-24.08.0-edge/bin/nextflow
mkdir: cannot create directory '/.nextflow': Permission denied
Exception in thread "main" java.lang.ExceptionInInitializerError
        at nextflow.cli.Launcher.init(Launcher.groovy:126)
        at nextflow.cli.Launcher.<init>(Launcher.groovy:87)
        at nextflow.cli.Launcher.main(Launcher.groovy:657)
Caused by: java.lang.IllegalStateException: Cannot create path '/.nextflow' -- check file system access permission
        at org.codehaus.groovy.vmplugin.v8.IndyInterface.fromCache(IndyInterface.java:321)
        at nextflow.Const.getHomeDir(Const.groovy:63)
        at org.codehaus.groovy.vmplugin.v8.IndyInterface.fromCache(IndyInterface.java:321)
        at nextflow.Const.<clinit>(Const.groovy:47)
        ... 3 more

```
Groovy [code](https://github.com/nextflow-io/nextflow/blob/33fab52d0c3080277a11090bad9d9f84932b21c6/modules/nf-commons/src/main/nextflow/Const.groovy#L63)

EDIT: for future reference:
```nix
# TODO: Set NXF_HOME=$TMPDIR or similar.
nativeInstallCheckInputs = [ versionCheckHook ];
doInstallCheck = true;

```
