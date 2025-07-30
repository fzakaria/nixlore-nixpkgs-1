From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Wed, 30 Jul 2025 12:47:01 +0000
Message-ID: <347353.c3136175463@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-3136175463
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the module, it seams to work OK (thanks for the amazing work :heart: )
However I have troubles when first setting up the service:
- I do not have registration enabled, as I don't want anyone on the internet to create accounts on my server
- But no base account are generated during initialisation.

One quick fix would be to enable temporarily the registration, and disable it later on.
Would there be a nix way to declaratively ensure users exist, with a specific passwordFile ?

EDIT:
In the service initialisation, if we launch Linkwarden with registration enabled, and iterate through the map of users to create, we can talk with the API endpoint to ensure they exist, and create them if they don't.
I don't really like this hack as I think it would be better done upstream, but should work enough
