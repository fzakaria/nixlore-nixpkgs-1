From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: #242084 follow up to fix defaultText
Date: Tue, 14 Jan 2025 10:58:33 +0000
Message-ID: <373472.c2589611436@nixpkgs.nixlore.dev>
In-Reply-To: <373472@nixpkgs.nixlore.dev>
References: <373472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373472#issuecomment-2589611436
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the rationale for this PR? The current implementation seems to work fine:
- [Rendered default value](https://search.nixos.org/options?channel=unstable&show=services.paperless.exporter.settings&from=0&size=30&sort=relevance&type=packages&query=exporter.settings) (search.nixos.org)
-
  lib.options.renderOptionValue (Edit: superseded by the above link)```bash
  read -d '' src <<'EOF' || :
  let
    # The parent of this PR
    rev = "fde4c4ad30064b6f924fb276b94e9162ce748a24";
    system = (builtins.getFlake "github:NixOS/nixpkgs/${rev}").lib.nixosSystem {
      system = "x86_64-linux";
      modules = [];
    };
    inherit (system.pkgs) lib;
    renderedText = (lib.options.renderOptionValue system.options.services.paperless.exporter.settings.default).text;
  in
    renderedText
  EOF
  nix eval --raw --expr "$src"
  ```
  Result:
  ```
  {
    compare-checksums = true;
    delete = true;
    no-color = true;
    no-progress-bar = true;
  }
  ```
