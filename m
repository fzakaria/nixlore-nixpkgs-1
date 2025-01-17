From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 17 Jan 2025 10:11:58 +0000
Message-ID: <350065.r2558430629@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#pullrequestreview-2558430629
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nixosTests.shoko` is hanging, the relevant error there: 
 > The server failed to start: System.UnauthorizedAccessException: Access to the path '/var/lib/shoko/settings-server.json' is denied.

Also adding an update script would be nice, for the webui package `passthru.updateSript = nix-update-script { };` should be sufficient, the shoko package uses dotnet which doesn't have a clean solution yet, but this should work:
```nix
  passthru.updateScript = _experimental-update-script-combinators.sequence [
    (gitUpdater { }).command
    (finalAttrs.passthru.fetch-deps)
  ];
```
