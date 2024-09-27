From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx file permissions seem to be wrong
Date: Fri, 27 Sep 2024 20:53:37 +0000
Message-ID: <343961.c2380046099@nixpkgs.nixlore.dev>
In-Reply-To: <343961@nixpkgs.nixlore.dev>
References: <343961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343961#issuecomment-2380046099
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `consumptionDir = true;`? I think there's a bug here that it doesn't use the defaults with the user and group config:

https://github.com/NixOS/nixpkgs/blob/3913c72204235cebbc151a875250b96df485ea60/nixos/modules/services/misc/paperless.nix#L249

Although it probably doesn't matter since it's world readable anyways but it should still be fixed.

The `index` dir I don't know who creates it or what it's used for. We are not creating it AFAICT which is interesting as everything in that dir should be ran as the paperless user and the parent dir should be owned by paperless too. Could you confirm the latter? It's not shown in your snippet.

What are the paths that it gets the permissions error on?
