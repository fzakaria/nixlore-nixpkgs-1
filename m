From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add option to automatically generate self-signed cert
Date: Sun, 02 Nov 2025 21:46:11 +0000
Message-ID: <381636.c3478394888@nixpkgs.nixlore.dev>
In-Reply-To: <381636@nixpkgs.nixlore.dev>
References: <381636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381636#issuecomment-3478394888
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this again, I explained it badly.

Kanidm throws a warning if the ssl cert is writable by the current user OR if it's possible for the current user to make the file writable (ex: `/path/to/certs/private.key` has perms `r--------` but `/path/to/certs` has perms `rwx------`, then it complains because the perms on `private.key` can be modified)

Thus, the only way to make a cert file that satisfies kanidm is to create it with a different user.

This could be `users.users.kanidm-cert-generator`, but given that the service isn't exposed (doesn't parse any network packets and such), running it as root seems fine.

Alternatively, we just decide to ignore the error. IMO it's pretty silly, I don't think the cert being writable is an issue at all, since it's not shared with any other services.
