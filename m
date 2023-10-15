From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostname --fqdn` broken with nsncd
Date: Sun, 15 Oct 2023 22:05:40 +0000
Message-ID: <261269.c1763516624@nixpkgs.nixlore.dev>
In-Reply-To: <261269@nixpkgs.nixlore.dev>
References: <261269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261269#issuecomment-1763516624
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to happen because the resolution flow (when nscd is running) looks like:

1. `hostname` calls `gethostname`, which uses the nodename (`uname -n`), which is the short hostname
1. `hostname` then calls `gethostbyname`, which invokes the nss machinery
2. `nscd` gets the request and processes the request according to the NSS rules; on my NixOS system this is `mymachines resolve files myhostname dns`
3. mymachines (from systemd) doesn't match
4. resolve (from systemd) does match, and returns a synthesized record; systemd internally determines the hostname for this using _only_ the nodename, so unless the nodename is already the FQDN then we fail here, and it does this before checking /etc/hosts.

I wonder if we can fix this by patching out the support in systemd-resolved for looking up the nodename, which will make it fall back to the result from /etc/hosts instead; on NixOS we can (probably) always assume that /etc/hosts will actually have the correct system hostname in it.
