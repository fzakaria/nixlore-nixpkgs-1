From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: non-deterministic java apps
Date: Wed, 03 Jan 2024 16:53:58 +0000
Message-ID: <278518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278518
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several ways to package a Java app inside Nixpkgs, and most of those package the final app into a `.jar` file. However, `.jar` files are not reproducible/deterministic by default.

[How to check for reproducibility?](https://github.com/NixOS/nixpkgs/blob/master/.github/ISSUE_TEMPLATE/unreproducible_package.md)

### Why are `.jar` files not deterministic?

When creating a `.jar` file Java will place a `META-INF/MANIFEST.MF` file inside the archive which will have the current date as its creation date, so it's non-deterministic.

There also might be a problem with the fact that changing a `.properties` file during the build process will put the current timestamp inside the file as a comment. These can usually be patched out without too much of a hassle.

One could just download the pre-built `.jar`-s and not worry about this, but I think it's important to build stuff from source.

---

Here are some ways java packages/apps are built inside Nixpkgs:
- using `javac`+`jar` by themselves (not too common)
- using `ant` (usually using bundled jars for dependencies)
- using `maven` (there's a generic builder: `maven.buildMavenPackage`)
- using `gradle` (you can use the gradle setup hook)

### Possible solutions to achieve determinism

There was a setup-hook called `canonicalize-jars-hook` which aimed to solve this problem by unwrapping and rewrapping jars with the creation dates set to a fixed time. However, this process had some flaws
- it didn't preserve compression-state (whether an entry is just stored or is compressed)
- it needed weird workarounds for messed up jar files
- it messed up `MANIFEST.MF`

A after https://github.com/NixOS/nixpkgs/pull/296549, `canonicalize-jars-hook` lives on as `stripJavaArchivesHook`, using `strip-nondeterminism` as the backend.

My previous attempts at fixing this:
- https://github.com/NixOS/nixpkgs/pull/278322
- https://github.com/NixOS/nixpkgs/pull/286805

If we don't want to or can't use `stripJavaArchivesHook` for some reason, we could use the tools provided by the build systems:

### Apache Ant
You can set `modificationtime` for the `<jar>` (and possibly `<war>`) tasks, usually in the `build.xml` files
Like this: `<jar modificationtime="0" ...>...</jar>`
To automate this you could use a script like this inside `postPatch`
```sh
# Fix jar timestamps for reproducibility
substituteInPlace build.xml \
    --replace-fail '<jar ' '<jar modificationtime="0" '
```
*(Note, that this also matches a space character after the `jar` word, so that it doesn't accidentally match other tasks starting with `jar`, though there's not likely to be one anyway)*

You could also use a dedicated `xml` modification tool like `xmlstarlet`
```sh
# Fix jar timestamps for reproducibility
xmlstarlet ed -L -a "//jar" -t attr -n "modificationtime" -v "0" build.xml
```
I tried to create `setup-hook` which does this automatically: https://github.com/NixOS/nixpkgs/pull/294516
However this would only work for `ant` projects

### Maven
You can set the `project.build.outputTimestamp` property

You can do this by adding `-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z` to the args given to the `mvn` command

or by patching the `pom.xml` file to have this:
```xml
<project>
  ...
  <properties>
    ...
    <project.build.outputTimestamp>1980-01-01T00:00:02Z</project.build.outputTimestamp>
  </properties>
  ...
</project>
```
### Gradle

If the project uses Groovy, you can add the following lines to `build.gradle`
```groovy
tasks.withType(AbstractArchiveTask) {
    preserveFileTimestamps = false
    reproducibleFileOrder = true
}
```
or if the project uses Kotlin you can add the following to `build.gradle.kts`
```kotlin
tasks.withType<AbstractArchiveTask> {
    isPreserveFileTimestamps = false
    isReproducibleFileOrder = true
}
```
This is automatically done by the gradle setup hook now.

### Without a build system
If the packaging script of an app uses the `jar` command directly, you could use the `--date` flag to specify a build date. Note, this flag does not exist on versions before `jdk17`.

Example:
```sh
jar --date="1980-01-01T00:00:02Z" --create Program.class > test.jar
```
---

Though I'd say that using `stripJavaArchivesHook` is your best bet, because it should work with any build tool

----

Progress with making everything deterministic:

### was already deterministic before opening this issue
- jogl (ant)
- prismlauncher (cmake's UseJava (javac+jar backend))
- rstudio (ant)
  - uses `ant` but doesn't create any jar files
- swt (javac+jar)

### Fixed
- [x] abcl (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278525)
- [x] arduino-core-unwrapped (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297566)
- [x] astral (javac+jar) (PR: https://github.com/NixOS/nixpkgs/pull/297131)
- [x] axis2 (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294597)
- [x] brmodelo (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297196)
- [x] calcoo (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278530)
- [x] dataexplorer (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297189)
- [x] dayon (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278532)
- [x] domination (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294968)
- [x] DisnixWebService (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294709)
- [x] fop (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294614)
- [x] freemind (ant) (PR: https://github.com/NixOS/nixpkgs/pull/298977)
- [x] freetts (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294631)
- [x] gcs (ant->golang) (PR: https://github.com/NixOS/nixpkgs/pull/279271)
- [x] gogui (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294739)
- [x] hdfview (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297160)
- [x] hydra-ant-logger (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278740)
- [x] ili2c (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278561)
- [x] jameica (ant (PR: https://github.com/NixOS/nixpkgs/pull/294619)
- [x] jasmin (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278567)
- [x] javacc (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278577)
- [x] javaCup (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278572)
- [x] java-service-wrapper (ant) (PR: https://github.com/NixOS/nixpkgs/pull/295154)
- [x] jdepend (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278534)
- [x] jedit (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297255)
- [x] jetbrains.jcef (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297717)
- [x] jffi (ant) (PR: https://github.com/NixOS/nixpkgs/pull/298989)
- [x] jna (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297193)
- [x] jpsxdec (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278739)
- [x] jugglinglab (ant->maven) (PR: https://github.com/NixOS/nixpkgs/pull/278788)
- [x] ktfmt (maven) (PR: https://github.com/NixOS/nixpkgs/pull/280283)
- [x] libbluray withJava (ant) (PR: https://github.com/NixOS/nixpkgs/pull/295055)
- [x] martyr (ant) (PR: https://github.com/NixOS/nixpkgs/pull/279424)
- [x] mkgmap (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294708)
- [x] openrocket (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297566)
- [x] pattypan (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278590)
- [x] processing (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297566)
- [x] projectlibre (ant) (PR: https://github.com/NixOS/nixpkgs/pull/294958)
- [x] scenebuilder (maven) (PR: https://github.com/NixOS/nixpkgs/pull/287319)
- [x] sleuthkit (ant) (PR: https://github.com/NixOS/nixpkgs/pull/295064)
- [x] sweethome3d (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297566)
- [x] trimmomatic (ant) (PR: https://github.com/NixOS/nixpkgs/pull/278776)
- [x] tvbrowser (ant): (PR: https://github.com/NixOS/nixpkgs/pull/298562)
- [x] xtreemfs (ant) (PR: https://github.com/NixOS/nixpkgs/pull/297566)

### attempted, seems difficult
- [ ] dbeaver (maven)
  - many failed attempts to update
  - uses tycho to fetch dependencies
    - puts timestamps into files and mirror-site names into the directory names
    - probably impossible ATM
- [ ] mindustry (gradle)
  - Inconsistent file name order
    - This is partially fixed in https://github.com/Anuken/Mindustry/pull/9443
  - The texture packer still has some ordering randomness inside the `Arc` library.
- [ ] i2p (ant)
  - not deterministic (unstable `<servlet>` order inside `.xml` files in the `.war` files)

### could be done
- [ ] gephi (maven)
  - needs default plugin version fix
  - needs fixed outputTimestamp

### not attempted
- [ ] buck (ant)
- [ ] more jetbrains stuff? (ant)
- [ ] libreoffice? (ant)
- [ ] polymake (ant)
- [ ] rabbitmq-java-client (ant)
  - uses python2
- There might be other packages that build jars which I didn't list here

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278518
