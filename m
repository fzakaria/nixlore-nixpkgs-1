From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 19 Jul 2024 20:18:22 +0000
Message-ID: <286658.c2240049249@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240049249
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work, @chayleaf ! It really helped with gradle packages and eased a lot of the verbosity.

However, this package still seems to face the same problems... I've done as you tell in the manual page you wrote, and rewrote the `package.nix` following the new model. Then, I ran `$(nix-build -A pkl.mitmCache.updateScript)`, that worked and generated the dependency file that I just pushed. However, when I tried to build the package, it seems not all dependencies are being pulled, as it still failed:
```
error: builder for '/nix/store/sag7gkf9qlb9ym4f7vb64r0bfncm4rv0-pkl-0.26.1.drv' failed with exit code 1;
       last 25 log lines:
       > Could not determine the dependencies of task ':bench:spotlessCheck'.
       > > Could not create task ':bench:spotlessJavaCheck'.
       >    > Could not create task ':bench:spotlessJava'.
       >       > Could not resolve all files for configuration ':bench:spotless865481289'.
       >          > Could not find com.google.googlejavaformat:google-java-format:1.21.0.
       >            Searched in the following locations:
       >              - https://repo.maven.apache.org/maven2/com/google/googlejavaformat/google-java-format/1.21.0/google-java-format-1.21.0.pom
       >            Required by:
       >                project :bench
       >
       > * Try:
       > > If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > For more on this, please refer to https://docs.gradle.org/8.8/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.
       >
       > BUILD FAILED in 1m 9s
       > 10 actionable tasks: 10 executed
       For full logs, run 'nix log /nix/store/sag7gkf9qlb9ym4f7vb64r0bfncm4rv0-pkl-0.26.1.drv'.
```
And this dependency (`com.google.googlejavaformat:google-java-format:1.21.0`) is indeed missing from the `deps.json` file.

As a test, I tried removing this dependency from the project, by adding:
```
  configurePhase = ''
    sed -ie "s#googleJavaFormat(libs.versions.googleJavaFormat.get())# #g" ./buildSrc/src/main/kotlin/pklJavaLibrary.gradle.kts
  '';
```
to the derivation. However, this resulted in another error:
```
error: builder for '/nix/store/p184jzg1xx1hxnwzzajydd33k9b2qv0c-pkl-0.26.1.drv' failed with exit code 1;
       last 25 log lines:
       > FAILURE: Build failed with an exception.
       >
       > * Where:
       > Build file '/build/source/buildSrc/build.gradle.kts' line: 3
       >
       > * What went wrong:
       > Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '4.3.1'] was not found in any of the following sources:
       >
       > - Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
       > - Included Builds (No included builds contain this plugin)
       > - Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:4.3.1')
       >   Searched in the following repositories:
       >     MavenRepo
       >     Gradle Central Plugin Repository
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > BUILD FAILED in 14s
       > 
       > 
       > <-------------> 0% WAITING> IDLE
       For full logs, run 'nix log /nix/store/p184jzg1xx1hxnwzzajydd33k9b2qv0c-pkl-0.26.1.drv'.
```
This one, however, seems to have been add to the dependency file:
```
  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/4.3.1": {
   "jar": "sha256-j8X5xgrEWoeaQXdoEbWf0s5cWtXkJW8S18i+rFCkHcg=",
   "module": "sha256-k+eJyXjl4QG8QXfLsnmFQSvMtpNtsA7MQeYoG4QD/F4=",
   "pom": "sha256-Fr3gZfWofPRP3FD5xbYNMS9xOgwbyq4AixJItHhojAo="
  },
  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/4.3.1": {
   "pom": "sha256-Oispc8Afy2j0kx8ZbNeLAzctoWrBYmqOPWMYVkNqlOc="
  },
```
So I am not sure what the issue is here... I notice the second item has the pom hash, but not the jar hash, is this related?
