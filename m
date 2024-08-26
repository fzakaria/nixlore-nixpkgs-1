From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 26 Aug 2024 17:22:29 +0000
Message-ID: <329764.rc1731561065@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1730997115@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1730997115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1731561065
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    coreutils
> +    makeWrapper
> +    unzip
> +  ];
> +
> +  doCheck = false;
> +
> +  installPhase = ''

Was able to reproduce the same error when building on an x86-64 Linux machine (NixOS).

Ran the same Maven command in non-quiet mode before the actual `MAVEN_PROJECT_VERSION` environment variable assignment.

```text
Running phase: installPhase
[INFO] Scanning for projects...
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/plugins/maven-help-plugin/3.4.1/maven-help-plugin-3.4.1.pom
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.361 s
[INFO] Finished at: 2024-08-26T17:17:03Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-help-plugin:3.4.1 or one of its dependencies could not be resolved:
[ERROR]         The following artifacts could not be resolved: org.apache.maven.plugins:maven-help-plugin:pom:3.4.1 (absent): Could not transfer artifact org.apache.maven.plugins:maven-help-plugin:pom:3.4.1 from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org: Temporary failure in name resolution
[ERROR] -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException

error: builder for '/nix/store/b9h4axd7fccr2r0z0m26vvwg8rhxna8p-sonar-scanner-cli-6.1.0.4477.drv' failed with exit code 1;
       last 10 log lines:
       > [ERROR] Plugin org.apache.maven.plugins:maven-help-plugin:3.4.1 or one of its dependencies could not be resolved:
       > [ERROR]        The following artifacts could not be resolved: org.apache.maven.plugins:maven-help-plugin:pom:3.4.1 (absent): Could not transfer artifact org.apache.maven.plugins:maven-help-plugin:pom:3.4.1 from/to central (https://repo.maven.apache.org/maven2): repo.maven.apache.org: Temporary failure in name resolution
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException
       > 
       For full logs, run 'nix log /nix/store/b9h4axd7fccr2r0z0m26vvwg8rhxna8p-sonar-scanner-cli-6.1.0.4477.drv'.
```

It's because Maven requires a separate plugin to evaluate the project version in `pom.xml`. Apparently the build on my AArch64 Darwin machine isn't network isolated which is why it passed there (`sandbox` defaults to true if not set in `/etc/nix/nix.conf` so not sure what's happening).
