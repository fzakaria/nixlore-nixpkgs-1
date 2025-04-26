From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Sat, 26 Apr 2025 23:54:08 +0000
Message-ID: <401917.c2832793456@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2832793456
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice find.

> Let's assume we're on Linux, where this logic runs.
> Then, even without using any impureEnvVars, we could set NIX_SSL_CERT_FILE to just be /etc/ssl/certs/ca-certificates.crt and it would function correctly.
(Not saying we should do this, just an option)

Yeah, I think that would work? In the sandbox on linux at least, although surely not with sandboxing disabled, and it sounds like not on OSX?

I can't tell if it's possible from here, but a better solution would be if this same code path also exported NIX_SSL_CERT_FILE inside the builder environment. That way it's only activated _if_ the path is mounted at that location, and it would then be impossible (under this code path) for `NIX_SSL_CERT_FILE` to point to an unreadable path.

If we're modifying the builder, it would also make sense to add a check that if `NIX_SSL_CERT_FILE` is set, and it _won't_ be readable inside the sandbox, then unset it. That should never be the case on linux, but might be the case on OSX?
