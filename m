From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Sun, 23 Mar 2025 16:23:04 +0000
Message-ID: <376060.c2746297118@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2746297118
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages, found with the following `find` command plus manual filtering, specifies `doCheck = false` due to cyclic/circular dependencies, and also specifies one of the previously-guarded flags attributes. I think this is enough to check if this PR could be merged without tree-wide package migration.

```sh
find pkgs/development/python-modules -type f -name "*.nix" \
  -exec grep -q "doCheck = false" {} \; \
  -exec grep -q "\([Cc]ircular\|[Cc]yclic\)" {} \; \
  -exec grep -q '\(disabledTest\|pytestFlags\|unittestFlags\)' {} \; \
  -print
```

@ofborg build python3Packages.pygments
@ofborg build python3Packages.torchmetrics
@ofborg build python3Packages.mlflow
@ofborg build python3Packages.libcst
@ofborg build python3Packages.build
@ofborg build python3Packages.opentelemetry-sdk
