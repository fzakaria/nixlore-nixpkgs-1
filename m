From: "lawcho" <lawcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neo4j launch failure: log4j config validation
Date: Fri, 15 Mar 2024 13:57:29 +0000
Message-ID: <296157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296157
X-GitHub-Login: lawcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Describe the bug

Neo4j does not start.

Instead, it prints errors about log4j config validation.

### Steps To Reproduce

`nix run nixpkgs#neo4j console`

### Expected behavior

Neo4j starts.

### Screenshots

```console
~$ nix run nixpkgs#neo4j console
Validating Neo4j configuration: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/conf/neo4j.conf
No issues found.

Validating user Log4j configuration: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/conf/user-logs.xml
5 issues found.
Error: Cannot access RandomAccessFile java.io.FileNotFoundException: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/neo4j.log (Permission denied)
Error: Could not create plugin of type class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: ManagerFactory [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$RollingRandomAccessFileManagerFactory@269f4bad] unable to create manager for [/nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/neo4j.log] with data [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$FactoryData@5ed731d0]
Error: Unable to invoke factory method in class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: No factory method found for class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender
Error: Null object returned for RollingRandomAccessFile in Appenders.
Error: Unable to locate appender "Neo4jLog" for logger config "root"

Validating server Log4j configuration: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/conf/server-logs.xml
20 issues found.
Warning: Cannot access RandomAccessFile java.io.FileNotFoundException: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/debug.log (Permission denied)
Warning: Could not create plugin of type class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: ManagerFactory [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$RollingRandomAccessFileManagerFactory@269f4bad] unable to create manager for [/nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/debug.log] with data [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$FactoryData@34625ccd]
Warning: Unable to invoke factory method in class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: No factory method found for class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender
Warning: Cannot access RandomAccessFile java.io.FileNotFoundException: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/http.log (Permission denied)
Warning: Could not create plugin of type class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: ManagerFactory [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$RollingRandomAccessFileManagerFactory@269f4bad] unable to create manager for [/nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/http.log] with data [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$FactoryData@419a20a6]
Warning: Unable to invoke factory method in class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: No factory method found for class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender
Warning: Cannot access RandomAccessFile java.io.FileNotFoundException: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/query.log (Permission denied)
Warning: Could not create plugin of type class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: ManagerFactory [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$RollingRandomAccessFileManagerFactory@269f4bad] unable to create manager for [/nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/query.log] with data [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$FactoryData@f27ea3]
Warning: Unable to invoke factory method in class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: No factory method found for class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender
Warning: Cannot access RandomAccessFile java.io.FileNotFoundException: /nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/security.log (Permission denied)
Warning: Could not create plugin of type class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: ManagerFactory [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$RollingRandomAccessFileManagerFactory@269f4bad] unable to create manager for [/nix/store/jd53907sj2m790xakyc0k9v1ygg2lwc2-neo4j-5.17.0/share/neo4j/logs/security.log] with data [org.apache.logging.log4j.core.appender.rolling.RollingRandomAccessFileManager$FactoryData@9bd0fa6]
Warning: Unable to invoke factory method in class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender for element RollingRandomAccessFile: java.lang.IllegalStateException: No factory method found for class org.apache.logging.log4j.core.appender.RollingRandomAccessFileAppender
Warning: Null object returned for RollingRandomAccessFile in Appenders.
Warning: Null object returned for RollingRandomAccessFile in Appenders.
Warning: Null object returned for RollingRandomAccessFile in Appenders.
Warning: Null object returned for RollingRandomAccessFile in Appenders.
Warning: Unable to locate appender "DebugLog" for logger config "root"
Warning: Unable to locate appender "HttpLog" for logger config "HttpLogger"
Warning: Unable to locate appender "QueryLog" for logger config "QueryLogger"
Warning: Unable to locate appender "SecurityLog" for logger config "SecurityLogger"

Configuration file validation failed.
Configuration contains errors. This validation can be performed again using 'neo4j-admin server validate-config'.
Run with '--verbose' for a more detailed error message.
~$ 

```

### Additional context

This issue is a near-duplicate of #259542 **but**:

* The errors are different (reading a `.pid` file vs XML files)
* I want to run `neo4j` on Ubuntu nix, but #259542 discusses a NixOS module

### Notify maintainers

@jonringer @offline

### Metadata

```console
~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-25-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296157
