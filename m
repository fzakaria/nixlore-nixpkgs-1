From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geoserver: errors during startup
Date: Fri, 17 Nov 2023 19:37:17 +0000
Message-ID: <268157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268157
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Multiple error messages are printed when geoserver is started using `geoserver-startup`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create shell containing geoserver package
```
nix shell nixpkgs#geoserver
```
2. Start geoserver using provided script
```
geoserver-startup

20:32:00 ERROR  [geoserver.logging] - Could not reconfigure LOG4J loggers
java.lang.IllegalArgumentException: Unable to create directory /nix/store/k48mvamdl41r60g4pr93nkm7r1najrr6-geoserver-2.23.0/share/geoserver/webapps/geoserver/data

20:32:01 ERROR  [context.ContextLoader] - Context initialization failed
org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'gwcXmlConfigResourceProvider' defined in URL [jar:file:/nix/store/k48mvamdl41r60g4pr93nkm7r1najrr6-geoserver-2.23.0/share/geoserver/webapps/geoserver/WEB-INF/lib/gs-gwc-2.23.0.jar!/geowebcache-core-context.xml]: Bean instantiation via constructor failed; nested exception is org.springframework.beans.BeanInstantiationException: Failed to instantiate [org.geoserver.gwc.config.GeoserverXMLResourceProvider]: Constructor threw exception; nested exception is java.lang.IllegalStateException: Unable to create /nix/store/k48mvamdl41r60g4pr93nkm7r1najrr6-geoserver-2.23.0/share/geoserver/webapps/geoserver/data
```
### Expected behavior
Script should run without errors.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268157
