From: "stefankreutz" <stefankreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntfy-sh: Add options for secrets files
Date: Fri, 20 Feb 2026 21:49:12 +0000
Message-ID: <352461.c3937314885@nixpkgs.nixlore.dev>
In-Reply-To: <352461@nixpkgs.nixlore.dev>
References: <352461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352461#issuecomment-3937314885
X-GitHub-Login: stefankreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an `ExecStartPre` script to the ntfy systemd service to concat

1. the ntfy config from the Nix store, and
2. an extra ntfy config supplied using agenix and `LoadCredential`.

The result is written to a file readable by ntfy only. I've adapted the `ExecStart` to have ntfy read this config.

Alternatively, one could supply the whole ntfy config using agenix.

Another approach could be to use a template. Maybe using <https://github.com/jhillyerd/agenix-template>. I haven't tested this though.

That said, I ended up writing my own ntfy server module because I also wanted it to listen on a protected UNIX socket file.
