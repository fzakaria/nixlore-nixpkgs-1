From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 10 Feb 2024 18:41:20 +0000
Message-ID: <276695.c1937092463@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-1937092463
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro Thanks for your review. 

> I believe there is still some configuration file that are not immutable

I think there are two kind of "configuration" files here: The ones that this PR moves into the store aren't real configuration files in the closer sense. They aren't meant for a human to _configure_ the azure-cli, but rather some mechanism to allow dynamic changes to the logic of the program, that's why we would want them to be in the nix store.

`.azure/config`, `.azure/azureProfile.json` are actual configuration, and I think these should stay outside of the store so users can actually set configuration. Users who want that part immutable as well could use home-manager for example.
