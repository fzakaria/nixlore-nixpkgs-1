From: "manuelderuiter" <manuelderuiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meilisearch@1.6.0 on x86_64-darwin
Date: Sat, 20 Jan 2024 12:41:53 +0000
Message-ID: <282283.c1902084795@nixpkgs.nixlore.dev>
In-Reply-To: <282283@nixpkgs.nixlore.dev>
References: <282283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282283#issuecomment-1902084795
X-GitHub-Login: manuelderuiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick response and your suggested fix works! I've tested it with the minimum flake.nix from below and added SystemConfiguration to the default.nix just like you said. I will go ahead and create a PR. 

My development environment is up and running again.

```nix
{
  description = "Issue 282283";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    defaultPackage.x86_64-darwin = nixpkgs.legacyPackages.x86_64-darwin.callPackage ./default.nix {
      inherit (nixpkgs.legacyPackages.x86_64-darwin.darwin.apple_sdk_11_0.frameworks) Security SystemConfiguration;
    };
  };
}
```
