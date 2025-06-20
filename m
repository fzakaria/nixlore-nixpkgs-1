From: =?utf-8?q?Paul_Li=C3=A9tar?= <pl2113@ic.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: disable configuration cache in nixDownloadDeps task
Date: Fri, 20 Jun 2025 23:26:22 +0000
Message-ID: <418577.patch.aa325c3ac157@nixpkgs.nixlore.dev>
In-Reply-To: <418577@nixpkgs.nixlore.dev>
References: <418577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418577/commits/aa325c3ac157d897a8ba3de05459d7bbc35db140
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If gradle is configured to use its configuration cache, the update
script for gradle apps fails with the following error:

```
Execution failed for task ':app:nixDownloadDeps'.
> Could not get unknown property 'configurations' for task ':app:nixDownloadDeps' of type org.gradle.api.DefaultTask.
```

We can circumvent this problem either by forcing the cache to be
disable using `--no-configuration-cache` or by marking the specific task
as being incompatible. The latter seems preferable and is what is
implemented here.

I honestly do not understand enough about Gradle to know what the
underlying issue is and whether there would be a way to make the task
compatible with it.

The configuration cache is enabled by default in new projects created
with `gradle init`, where a `gradle.properties` file is populated with
`org.gradle.configuration-cache=true`.
---
 pkgs/development/tools/build-managers/gradle/init-deps.gradle | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/gradle/init-deps.gradle b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
index 2cb577efaec9..e65dfe2d71af 100644
--- a/pkgs/development/tools/build-managers/gradle/init-deps.gradle
+++ b/pkgs/development/tools/build-managers/gradle/init-deps.gradle
@@ -1,6 +1,7 @@
 gradle.projectsLoaded {
   rootProject.allprojects {
     task nixDownloadDeps {
+      notCompatibleWithConfigurationCache("configuration cache not supported")
       doLast {
         configurations.findAll{it.canBeResolved}.each{it.resolve()}
         buildscript.configurations.findAll{it.canBeResolved}.each{it.resolve()}
