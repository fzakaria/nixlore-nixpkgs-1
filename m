From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/ca: add support for hashed certificates
Date: Wed, 01 Jan 2025 17:34:36 +0000
Message-ID: <303265.c2567088849@nixpkgs.nixlore.dev>
In-Reply-To: <303265@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265#issuecomment-2567088849
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find a solution that didn't use IFD. You could symlink the new hashed folder to /etc/ssl/certs, but that removes ca-certificates.crt and ca-bundle.crt, and I couldn't find an alternative to builtins.readDir (maybe symlinkJoin?) that symlinked each cert from that folder individually while keeping /etc/ssl/certs writable and the default bundles. But if anyone else wants to take a look feel free.
