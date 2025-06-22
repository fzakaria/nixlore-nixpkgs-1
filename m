From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prefect: add user to service
Date: Sun, 22 Jun 2025 23:30:57 +0000
Message-ID: <418961.c2994524168@nixpkgs.nixlore.dev>
In-Reply-To: <418961@nixpkgs.nixlore.dev>
References: <418961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418961#issuecomment-2994524168
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur hey sorry to tag you here, i noticed you were involved in systemd and i seem to be hitting a weird edge case. No worries at all if you dont have time to respond.

Prefect has some static assets that are copied over from the derivation when the service starts. Currently prefects runs as a dynamic user. When prefect gets updated it runs into a non writeable permission issue.
Im having a hard time understanding why since i thought systemd would take care to change file owneeship in var lib prefect on startup. When the service first starts of course there is no problem.

If you have any clues as to why or have ideas of stuff to try, im interested. If not , no worries at all.
Im at a point where i was thinking of allocating a user id to prevent that.
