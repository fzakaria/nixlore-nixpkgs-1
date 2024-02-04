From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 13:37:25 +0000
Message-ID: <286172.r1861428284@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#pullrequestreview-1861428284
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay no, I found a big issue with the `mode` setting. When not changing the mode from its default of 660 (which is 1224 in octal), the socket is created with `s-w--w-r-T` permissions which is completely wrong (but apparently enough for replication to still work?). I had to set the mode to 438 (which is 666 in octal) to get `srw-rw-rw-` permissions on the socket.
Apparently, Synapse interprets the mode as octal even if it's a (decimal) integer, so we would need to serialize this as `mode: 0o660` or something similar in the generated yaml file.

EDIT: also the final `homeserver.yaml` still contains `port: null` for all UDS listeners and `mode: 660`,`path: null` for all TCP listeners.
