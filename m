From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davmail: Fails to work with JavaFX reliant setups
Date: Tue, 17 Jun 2025 04:41:45 +0000
Message-ID: <417433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417433
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Certain Office setups require redirections to URLs that cannot be opened with an external browser (e.g. Safari, Firefox, Chrome), so Davmail comes with its own browser implementation that relies on JavaFX.

However, the Davmail package fails to load JavaFX:
```
2025-06-16 12:35:28,163 WARN  [ImapConnection-62733] davmail.exchange.auth.O365InteractiveAuthenticator  - Unable to load JavaFX (OpenJFX), switch to manual mode
```

It's unclear whether the Davmail package installs the necessary OpenJFX dependencies, but even if it does, Davmail itself might need to be improved because if using a system provided JRE (like it would happen in a Nix shell that uses Davmail), it assumes so system-wide JavaFX setup:

See https://github.com/mguessan/davmail/blob/master/src/bin/davmail
```
if [ -e "$BASE/jre/bin/java" ]; then
  JAVA=$BASE/jre/bin/java
  JAVA_OPTS="$JAVA_OPTS --add-exports java.base/sun.net.www.protocol.https=ALL-UNNAMED"
  echo "Using embedded JRE"
  $JAVA -version
elif  java -version 2>&1 >/dev/null | grep -q "version" ; then
  echo "Using system provided JRE"
  java -version

  if [ -e "/usr/lib/jvm/openjfx" ]; then
    echo "Enable OpenJFX"
    JAVA_OPTS="$JAVA_OPTS --add-exports java.base/sun.net.www.protocol.https=ALL-UNNAMED"
    JAVA_OPTS="$JAVA_OPTS -Djava.library.path=/usr/lib/jvm/openjfx --module-path /usr/lib/jvm/openjfx --add-modules javafx.base,javafx.controls,javafx.web,javafx.fxml,javafx.swing"
  elif [ -e "/usr/share/openjfx" ]; then
    # matches Kubuntu
    echo "Enable OpenJFX"
    JAVA_OPTS="$JAVA_OPTS --add-exports java.base/sun.net.www.protocol.https=ALL-UNNAMED"
  else
    # add JFX to classpath with OpenJDK 11
    JFX_CLASSPATH=/usr/share/java/javafx-base.jar:/usr/share/java/javafx-controls.jar:/usr/share/java/javafx-fxml.jar:/usr/share/java/javafx-graphics.jar:/usr/share/java/javafx-media.jar:/usr/share/java/javafx-swing.jar:/usr/share/java/javafx-web.jar
  fi
elif [ -e "$BASE/davmail.jar" ]; then
  # display message for platform independent package
  echo "Java not found, try davmail azul to fetch latest Azul JRE"
  exit 1
fi
```

I've ended up having to fallback on using Davmail outside of a Nix shell since my setup requires the redirect URIs pointing to non standard browser URLs.

### Steps to reproduce

Create a Nix package with davmail in O365Interactive mode, and run through authentication steps.

### Expected behaviour

JavaFX should be used in O365Interactive

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

NA

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417433
