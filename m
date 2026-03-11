From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Wed, 11 Mar 2026 21:23:17 +0000
Message-ID: <419274.c4042300934@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-4042300934
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I faced the same issue on a new Paperless installation with SSO enabled. After logging in and out for the first time, the `granian` service became unresponsive, and even a basic command like `curl http://127.0.0.1:28981` would hang forever. 

Currently, I have resolved this problem by upgrading `granian` to the latest version through an overlay. If the service remains operational tomorrow, I plan to send a PR to upgrade the upstream package. For anyone interested, here is the overlay I'm using right now:
```
nixpkgs.overlays = [
  (_final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (_pyFinal: pyPrev: {
        granian = pyPrev.granian.overridePythonAttrs (old: rec {
          version = "2.7.2";
          src = prev.fetchFromGitHub {
            owner = "emmett-framework";
            repo = "granian";
            tag = "v${version}";
            hash = "sha256-6CtmoY3BHO2t+ZjMzZPKUufOkaal0K+MTYhC1eiVXWQ=";
          };
          cargoDeps = prev.rustPlatform.fetchCargoVendor {
            inherit (old) pname;
            inherit version src;
            hash = "sha256-7KeidUDMH79b8qgAR5bvY8tAmW5OHmVtLIdb9LlP9w0=";
          };
        });
      })
    ];
  })
];

```
