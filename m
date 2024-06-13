From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Thu, 13 Jun 2024 14:49:18 +0000
Message-ID: <309969.c2165899829@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#issuecomment-2165899829
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@james-atkins @ambroisie thank you both for your comments. I've changed the way things work here to try and account for the edge cases.

I went with @ambroisie's suggestion of allowing passing a user with the correct permissions into the module, rather than attempting to change the permissions of an external directory on the fly (which users may not expect).

It is now effectively expected for users to create a system user with the appropriate permissions when specifying a custom data directory. Doing so will disable the `DynamicUser` behaviour of the systemd service, which should make things more predictable.

I tried to include a wealth of documentation. Please review and check that it's accurate/useful.
