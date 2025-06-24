From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Tue, 24 Jun 2025 16:23:10 +0000
Message-ID: <409394.rc2164438518@nixpkgs.nixlore.dev>
In-Reply-To: <409394.rc2157494411@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.rc2157494411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2164438518
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/minimal.nix b/pkgs/by-name/so/sonar-scanner-cli/minimal.nix

Yup, we essentially go from this...

```text
.
└── pkgs
    ├── by-name
    │   └── so
    │       └── sonar-scanner-cli
    │           ├── package.nix
    │           └── minimal.nix (+, broken Source link?)
    └── top-level
        └── all-packages.nix (+)
```

...to this...

```text
.
└── pkgs
    └── by-name
        └── so
            ├── sonar-scanner-cli
            │   └── package.nix
            └── sonar-scanner-cli-minimal
                └── package.nix (+, working Source link?)
```

They're still adjacent, it's just at the folder level for the package names instead of the Nix files themselves. We happen to also get 2 extra benefits (no need to touch `all-packages.nix` and I think it'll get a working Source link in the Nixpkgs browser) by doing this.

This strategy also works well for major version aliasing.

```text
.
└── pkgs
    └── by-name
        └── {pname[:2]}
            ├── {pname}_1.nix
            │   └── package.nix
            ├── {pname}_2.nix
            │   └── package.nix
            └── {pname}.nix
                └── package.nix (alias to {pname}_2)
```
