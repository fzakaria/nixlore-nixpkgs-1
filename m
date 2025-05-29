From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Thu, 29 May 2025 05:33:43 +0000
Message-ID: <409394.c2918342462@nixpkgs.nixlore.dev>
In-Reply-To: <409394@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#issuecomment-2918342462
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the only difference is the JRE being used, it's probably better to just pass in the minimal JRE as a parameter to the existing `sonar-scanner-cli` derivation instead of copying the entire derivation. `bash` v. `bashNonInteractive`, `curl` v. `curlMinimal`, and `systemdMinimal` v. `systemd` are good examples.

https://github.com/NixOS/nixpkgs/blob/f062b72dc86d2b7078626df2d0014913f6e00b44/pkgs/top-level/all-packages.nix#L2752-L2778

```nix
# ...

  sonar-scanner-cli-minimal = sonar-scanner-cli.override {
    jre = jre_minimal.override {
      modules = [
        "java.base"
        "java.logging"
        "java.naming"
        "java.sql"
        "java.xml"
        "jdk.crypto.ec"
        "jdk.jdwp.agent"
        "jdk.unsupported"
      ];
    };
  };

# ...
```

Though we may as well replace `jre` with `jdk` in this package's derivation since it's just an alias.

https://github.com/NixOS/nixpkgs/blob/f062b72dc86d2b7078626df2d0014913f6e00b44/pkgs/top-level/all-packages.nix#L5758-L5759

The current maintainer hasn't been active for awhile now, so you may want to add yourself instead.

---

The PR title should be `sonar-scanner-cli-minimal: init at 7.1.0.4889` so OfBorg runs the right checks.
