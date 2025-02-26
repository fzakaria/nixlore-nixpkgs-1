From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox-documents & netbox-floorplan-plugin: fails to launch for netbox
Date: Wed, 26 Feb 2025 13:14:22 +0000
Message-ID: <385193.c2684926721@nixpkgs.nixlore.dev>
In-Reply-To: <385193@nixpkgs.nixlore.dev>
References: <385193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385193#issuecomment-2684926721
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Floorplan plugin is known issue, I accidentally suggested to just update the pr to the newest version right before merging it.
Waiting for: https://github.com/NixOS/nixpkgs/pull/376100

This should (finally (after many edits)) work:
```nix
(netbox-floorplan-plugin.overridePythonAttrs (previous: {
  version = "0.5.0";
  src = previous.src.override {
    tag = "0.5.0";  # they forgot the 'v', see https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/0.5.0
    hash = "sha256-tN07cZKNBPraGnvKZlPEg0t8fusDkBc2S41M3f5q3kc=";
  };
}))
```
