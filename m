From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scenebuilder: 20.0.0 -> 21.0.1, make deterministic
Date: Mon, 22 Apr 2024 21:28:01 +0000
Message-ID: <287319.c2070982413@nixpkgs.nixlore.dev>
In-Reply-To: <287319@nixpkgs.nixlore.dev>
References: <287319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287319#issuecomment-2070982413
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an error on my ipv6 host in a university network on this package as well, could be a maven thing
```
scenebuilder-21.0.1-maven-deps> [INFO] Scanning for projects...
scenebuilder-21.0.1-maven-deps> Downloading from sonatype-snapshots: https://oss.sonatype.org/content/repositories/snapshots/org/junit/junit-bom/5.10.0/junit-bom-5.10.0.pom
scenebuilder-21.0.1-maven-deps> Downloading from gluon-nexus: https://nexus.gluonhq.com/nexus/content/repositories/releases/org/junit/junit-bom/5.10.0/junit-bom-5.10.0.pom
scenebuilder-21.0.1-maven-deps> Downloading from central: https://repo.maven.apache.org/maven2/org/junit/junit-bom/5.10.0/junit-bom-5.10.0.pom
scenebuilder-21.0.1-maven-deps> [ERROR] [ERROR] Some problems were encountered while processing the POMs:
scenebuilder-21.0.1-maven-deps> [ERROR] Non-resolvable import POM: The following artifacts could not be resolved: org.junit:junit-bom:pom:5.10.0 (absent): Could not transfer artifact org.junit:junit-bom:pom:5.10.0 from/to sonatype-snapshots (https://oss.sonatype.org/content/repositories/snapshots/): Network is unreachable @ line 47, column 25
scenebuilder-21.0.1-maven-deps> [ERROR] 'dependencies.dependency.version' for org.junit.jupiter:junit-jupiter-api:jar is missing. @ line 58, column 21
scenebuilder-21.0.1-maven-deps> [ERROR] 'dependencies.dependency.version' for org.junit.jupiter:junit-jupiter-params:jar is missing. @ line 63, column 21
scenebuilder-21.0.1-maven-deps> [ERROR] 'dependencies.dependency.version' for org.junit.jupiter:junit-jupiter-engine:jar is missing. @ line 68, column 21
scenebuilder-21.0.1-maven-deps>  @ 
scenebuilder-21.0.1-maven-deps> [ERROR] The build could not read 1 project -> [Help 1]
scenebuilder-21.0.1-maven-deps> [ERROR]   
scenebuilder-21.0.1-maven-deps> [ERROR]   The project com.gluonhq.scenebuilder:parent:21.0.1-SNAPSHOT (/tmp/nix-build-scenebuilder-21.0.1-maven-deps.drv-0/source/pom.xml) has 4 errors
scenebuilder-21.0.1-maven-deps> [ERROR]     Non-resolvable import POM: The following artifacts could not be resolved: org.junit:junit-bom:pom:5.10.0 (absent): Could not transfer artifact org.junit:junit-bom:pom:5.10.0 from/to sonatype-snapshots (https://oss.sonatype.org/content/repositories/snapshots/): Network is unreachable @ line 47, column 25 -> [Help 2]
scenebuilder-21.0.1-maven-deps> [ERROR]     'dependencies.dependency.version' for org.junit.jupiter:junit-jupiter-api:jar is missing. @ line 58, column 21
scenebuilder-21.0.1-maven-deps> [ERROR]     'dependencies.dependency.version' for org.junit.jupiter:junit-jupiter-params:jar is missing. @ line 63, column 21
scenebuilder-21.0.1-maven-deps> [ERROR]     'dependencies.dependency.version' for org.junit.jupiter:junit-jupiter-engine:jar is missing. @ line 68, column 21
scenebuilder-21.0.1-maven-deps> [ERROR] 
scenebuilder-21.0.1-maven-deps> [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
scenebuilder-21.0.1-maven-deps> [ERROR] Re-run Maven using the -X switch to enable full debug logging.
scenebuilder-21.0.1-maven-deps> [ERROR] 
scenebuilder-21.0.1-maven-deps> [ERROR] For more information about the errors and possible solutions, please read the following articles:
scenebuilder-21.0.1-maven-deps> [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/ProjectBuildingException
scenebuilder-21.0.1-maven-deps> [ERROR] [Help 2] http://cwiki.apache.org/confluence/display/MAVEN/UnresolvableModelException
scenebuilder-21.0.1-maven-deps> 
```
on my ipv4 host on a home network it worked fine however
