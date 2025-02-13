From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Thu, 13 Feb 2025 11:51:59 +0000
Message-ID: <375144.c2656363776@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2656363776
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt: This seems to have broken checkov, it is possible to work around by pinning the version:
```
pkgs.checkov.overridePythonAttrs {
  dependencies = map (pkg:
    if pkg.pname == "cyclonedx-python-lib" then
      pkg.overrideAttrs (old: rec {
        name = builtins.replaceStrings [ old.version ] [ version ] old.name;
        version = "7.6.2";
        src = pkgs.fetchFromGitHub {
          owner = "CycloneDX";
          repo = "cyclonedx-python-lib";
          tag = "v${version}";
          hash = "sha256-nklizCiu7Nmynjd5WU5oX/v2TWy9xFVF4GkmCwFKZLI=";
        };
      })
    else
      pkg
  ) pkgs.checkov.dependencies;
}
```

They have it pinned to the older version https://github.com/bridgecrewio/checkov/blob/main/Pipfile#L69

The question is how do we handle these local dependency limitations. Do we create a new `cyclonedx-python-lib_7`, do we inline it inside the `checkov` package or do we try to patch it to work?
