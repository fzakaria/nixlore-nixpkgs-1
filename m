From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 19:38:43 +0000
Message-ID: <261867.rc1366025726@nixpkgs.nixlore.dev>
In-Reply-To: <261867.rc1365975736@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev> <261867.rc1365975736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#discussion_r1366025726
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -349,7 +364,6 @@ in
>          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
>        };
>        environment = env // {
> -        PATH = mkForce pkg.path;

I believe the former are nixos module specific variables to solve some problems (or just make life easier) for the latter.

For example `script` will create a new derivation with your code, allowing you to write multiple lines, which is not possible in `ExecStart`. Same for `preStart`. 

`environment` allows you to to set several environment variables, sets multiple `ENVIRONMENT=` in the service file. This cannot be done with the `serviceConfig` attrset, because an attrset only allows a single value per key.

Stuff like that. Just nix-specific things that are either there due to limitations or shorthands. In this case, `path` helps us out as it allows us not to override `PATH`, but rather extend it?
