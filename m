From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mealie` crashes on start-up, complaining about access to `/app/data`
Date: Mon, 22 Jul 2024 12:10:31 +0000
Message-ID: <329020.c2242803586@nixpkgs.nixlore.dev>
In-Reply-To: <329020@nixpkgs.nixlore.dev>
References: <329020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329020#issuecomment-2242803586
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CoderThomasB `mealie` was made for service inside a docker container. We had to patch the sources in order to change the data dir based on some env vars.
So you'll need to setup environment variables like what is done on the module (See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/mealie.nix#L58)

@eclairevoyant Do you think a specific description (or maybe just a comment) in the package should be done ? Or should I just close this issue as "not a bug" ?
