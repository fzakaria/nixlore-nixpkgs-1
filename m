From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Wed, 07 Feb 2024 22:53:43 +0000
Message-ID: <276695.c1933068091@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-1933068091
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased this PR to pull in the v2.56.0 update and updated the extensions accordingly.
- Fixed a minor bug in the jq update script.
- Added a toggle `withImmutableConfig` to disable the immutable config patch when needed.
  Can be built with 
  ```sh
  nix build --impure --expr 'with (import ./. {}); azure-cli.override { withImmutableConfig = false; }'
  ```
- Added `withExtensions` function as syntactical sugar to passthru. CLI with extensions can now be built with
  ```sh
   nix build --impure --expr 'with (import ./. {}); azure-cli.withExtensions [ azure-cli.extensions.aks-preview ]'
   ```

I will create a followup PR with an extensions that needs manual packaging so the structure for this is also given.
