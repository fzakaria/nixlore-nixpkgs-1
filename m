From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 06 Sep 2024 04:02:10 +0000
Message-ID: <339197.rc1746481702@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1746481702
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,102 @@
> [...]
> -  dontUnpack = true;
> +  mitmCache = gradle.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +  __darwinAllowLocalNetworking = true;
> +
> +  patches = [ ./add-build-dependencies.patch ];

I'm unhappy with this but could not get nextflow to compile otherwise. I don't know whether this is an issue with `mitm-cache` (i.e. maybe it does not correctly provide the dependencies) or an issue with nextflow's gradle config (i.e. it does not correctly list [transitive?] deps).

I was able to compile nextflow without issues in a `nix-shell` env with just `javac` & `make` at hand. But using the `mitm-cache` approach (as necessary for a derivation which should build deterministically), some deps were simply not fetched. For example, when removing `api "org.ow2.asm:asm-util:9.7"` (from the patch), the compilation aborts with:

```bash
...
nextflow> > Task :plugins:nf-wave:processResources
nextflow> > Task :nf-commons:compileGroovy FAILED
nextflow> > Task :plugins:nf-azure:copyPluginLibs
nextflow> > Task :plugins:nf-amazon:copyPluginLibs
nextflow> > Task :plugins:nf-google:copyPluginLibs
nextflow> FAILURE: Build failed with an exception.
nextflow> * What went wrong:
nextflow> Execution failed for task ':nf-commons:compileGroovy'.
nextflow> > Could not resolve all files for configuration ':nf-commons:detachedConfiguration1'.
nextflow>    > Could not find org.ow2.asm:asm-util:9.7.
nextflow>      Searched in the following locations:
nextflow>        - https://repo.maven.apache.org/maven2/org/ow2/asm/asm-util/9.7/asm-util-9.7.pom
nextflow>        - https://repo.eclipse.org/content/groups/releases/org/ow2/asm/asm-util/9.7/asm-util-9.7.pom
nextflow>        - https://oss.sonatype.org/content/repositories/snapshots/org/ow2/asm/asm-util/9.7/asm-util-9.7.pom
nextflow>        - https://s3-eu-west-1.amazonaws.com/maven.seqera.io/releases/org/ow2/asm/asm-util/9.7/asm-util-9.7.pom
nextflow>        - https://s3-eu-west-1.amazonaws.com/maven.seqera.io/snapshots/org/ow2/asm/asm-util/9.7/asm-util-9.7.pom
nextflow>      Required by:
nextflow>          project :nf-commons > org.apache.groovy:groovy-console:4.0.22
nextflow> * Try:
nextflow> > Run with --stacktrace option to get the stack trace.
nextflow> > Run with --info or --debug option to get more log output.
nextflow> > Run with --scan to get full insights.
nextflow> > Get more help at https://help.gradle.org.
nextflow> Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
nextflow> You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
nextflow> For more on this, please refer to https://docs.gradle.org/8.8/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
nextflow> BUILD FAILED in 40s
nextflow> 19 actionable tasks: 19 executed
```

I tested with

```bash
nix build -L .#nextflow.mitmCache.updateScript && ./result && nix build -L  .#nextflow
```

The `mitmCache.updateScript` runs throught but building itself yields the above errors.

Here is the diff to reproduce the error:

```diff
diff --git a/pkgs/development/interpreters/nextflow/add-build-dependencies.patch b/pkgs/development/interpreters/nextflow/add-build-dependencies.patch
index ccc774245d8c..cfd4d3629c16 100644
--- a/pkgs/development/interpreters/nextflow/add-build-dependencies.patch
+++ b/pkgs/development/interpreters/nextflow/add-build-dependencies.patch
@@ -2,7 +2,7 @@ diff --git a/modules/nf-commons/build.gradle b/modules/nf-commons/build.gradle
 index 2a5c6ec70..a29305106 100644
 --- a/modules/nf-commons/build.gradle
 +++ b/modules/nf-commons/build.gradle
-@@ -26,6 +26,12 @@ sourceSets {
+@@ -26,6 +26,11 @@ sourceSets {

  dependencies {
      api "ch.qos.logback:logback-classic:1.4.14"
@@ -10,7 +10,6 @@ index 2a5c6ec70..a29305106 100644
 +    api "org.apache.groovy:groovy-datetime:4.0.22"
 +    api "org.apache.groovy:groovy-dateutil:4.0.22"
 +    api "org.apache.groovy:groovy-sql:4.0.22"
-+    api "org.ow2.asm:asm-util:9.7"
 +    api "org.abego.treelayout:org.abego.treelayout.core:1.0.3"
      api "org.apache.groovy:groovy:4.0.22"
      api "org.apache.groovy:groovy-nio:4.0.22"
```

I basically just copy & pasted the "missing" deps from the error messages and build the patch accordingly.
