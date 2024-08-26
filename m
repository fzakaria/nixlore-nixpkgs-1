From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 26 Aug 2024 17:43:23 +0000
Message-ID: <329764.rc1731592972@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1730997115@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1730997115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1731592972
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

Might need to either use some `jq`-like XML parsing tool to read `project.version` from `pom.xml` or just find the first ZIP named `sonar-scanner-*.zip` in `target`.

The reasoning behind using the Maven help plugin instead of either of the above is because the project version can be substituted out (see [Maven CI Friendly Versions](https://maven.apache.org/maven-ci-friendly.html)). This makes it unsafe to just parse `pom.xml` for some setups (this package is fine, but someone may blindly copy this package's logic) and requires actual eval by Maven itself to resolve the version.

We'll probably need to go with the filename search option instead. For reference, here's what the `target` folder looks like in that repository after building with `mvn package`:

```text
sonar-scanner-cli/
├── ...
└── target/
    ├── archive-tmp/
    │   └── ...
    ├── classes/
    │   └── ...
    ├── generated-sources/
    │   └── ...
    ├── generated-test-sources/
    │   └── ...
    ├── maven-archiver/
    │   └── ...
    ├── maven-status/
    │   └── ...
    ├── site/
    │   └── ...
    ├── surefire-reports/
    │   └── ...
    ├── test-classes/
    │   └── ...
    ├── bom.json
    ├── original-sonar-scanner-cli-6.1-SNAPSHOT.jar
    ├── sonar-scanner-6.1-SNAPSHOT.zip/
    │   └── sonar-scanner-6.1-SNAPSHOT/
    │       ├── bin/
    │       │   └── ...
    │       ├── conf/
    │       │   └── ...
    │       └── lib/
    │           └── ...
    └── sonar-scanner-cli-6.1-SNAPSHOT.jar
```

Since there's only a single ZIP file named `sonar-scanner-*.zip`, this should be safe-enough for now.
