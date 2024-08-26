From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 26 Aug 2024 09:46:43 +0000
Message-ID: <329764.rc1730997115@nixpkgs.nixlore.dev>
In-Reply-To: <329764.patch.15274d3efe10@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.patch.15274d3efe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1730997115
X-GitHub-Login: SuperSandro2000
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

Something in here is silently failing:

```
[WARNING] okio-3.6.0.jar, okio-jvm-3.6.0.jar define 1 overlapping resource: 
[WARNING]   - META-INF/okio.kotlin_module
[WARNING] maven-shade-plugin has detected that some files are
[WARNING] present in two or more JARs. When this happens, only one
[WARNING] single version of the file is copied to the uber jar.
[WARNING] Usually this is not harmful and you can skip these warnings,
[WARNING] otherwise try to manually exclude artifacts based on
[WARNING] mvn dependency:tree -Ddetail=true and the above output.
[WARNING] See https://maven.apache.org/plugins/maven-shade-plugin/
[INFO] Minimized 4531 -> 2998 (66%)
[INFO] Replacing original artifact with shaded artifact.
[INFO] Replacing /build/source/target/sonar-scanner-cli-6.1-SNAPSHOT.jar with /build/source/target/sonar-scanner-cli-6.1-SNAPSHOT-shaded.jar
[INFO] 
[INFO] --- assembly:3.7.1:single (cli) @ sonar-scanner-cli ---
[INFO] Reading assembly descriptor: src/main/assembly/noarch.xml
[INFO] Building zip: /build/source/target/sonar-scanner-6.1-SNAPSHOT.zip
[WARNING] Goal makeAggregateBom requires online mode for execution but Maven is currently offline, skipping
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  5.183 s
[INFO] Finished at: 2024-08-25T10:30:07Z
[INFO] ------------------------------------------------------------------------
Running phase: installPhase
error: builder for '/nix/store/hmi2lsf4z937dbbsmi86b4dhs9jknw36-sonar-scanner-cli-6.1.0.4477.drv' failed with exit code 1;
```
