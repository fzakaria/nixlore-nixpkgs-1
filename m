From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: set jdkOnBuild
Date: Sat, 17 May 2025 11:51:35 +0000
Message-ID: <407902.r2848259118@nixpkgs.nixlore.dev>
In-Reply-To: <407902@nixpkgs.nixlore.dev>
References: <407902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407902#pullrequestreview-2848259118
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin (both aarch64 and x86_64):

```
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build

> Configure project :
Trust store file /private/tmp/nix-build-signald-0.23.2.drv-0/tmp.YCE6DQEE0M/keystore does not exist or is not readable. This may lead to SSL connection failures.
Could not initialize SSL context. Used properties: {java.home=/nix/store/3clfkf49kf9j00xr75zsag78h72zcwxd-zulu-ca-jdk-17.0.12/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home, javax.net.ssl.keyStore=null, javax.net.ssl.keyStorePassword=null, javax.net.ssl.keyStoreProvider=null, javax.net.ssl.keyStoreType=null, javax.net.ssl.trustStore=/private/tmp/nix-build-signald-0.23.2.drv-0/tmp.YCE6DQEE0M/keystore, javax.net.ssl.trustStorePassword=2TPT7SKCIMLF66UM, javax.net.ssl.trustStoreProvider=null, javax.net.ssl.trustStoreType=null, ssl.KeyManagerFactory.algorithm=null, ssl.TrustManagerFactory.algorithm=null}

FAILURE: Build failed with an exception.

* Where:
Build file '/private/tmp/nix-build-signald-0.23.2.drv-0/source/build.gradle' line: 14

* What went wrong:
Plugin [id: 'com.github.gmazzo.buildconfig', version: '3.0.3'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.github.gmazzo.buildconfig:com.github.gmazzo.buildconfig.gradle.plugin:3.0.3')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 6s
```
