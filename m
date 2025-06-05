From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 19:20:22 +0000
Message-ID: <400194.rc2129966802@nixpkgs.nixlore.dev>
In-Reply-To: <400194.rc2129326752@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.rc2129326752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129966802
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,64 @@
> [...]
> +The Draupnir Matrix user expects to be free of any rate limiting.
> +See [Synapse #6286](https://github.com/matrix-org/synapse/issues/6286)
> +for an example on how to achieve this.
> +
> +If you want Draupnir to be able to deactivate users, move room aliases, shut down rooms, etc.
> +you'll need to make the Draupnir user a Matrix server admin.
> +
> +Now invite the Draupnir user to the management room.

As far as I can tell it simply tried to join the specified room without waiting for an invitation. If the homeserver then denies that join request, Draupnir will simply crash and try again next restart.

Meaning it does not matter who sends the invite, because it simply lacks the logic to even consider an invitation.
It is also possible to have the management room public and allow Draupnir to join that way, but Draupnir will yell at you if you do so in an attempt to make you aware that there is absolutely no access control within that room.

Added the following sentence as a result of this review:

> Draupnir will automatically try to join this room on startup.

and slipped the word "private" into

> First create a new unencrypted, private room which [...]

I think I would prefer to leave this as vague as it is now, without explaining in the manual how exactly the invite logic is implemented.

Let me know if you disagree.
