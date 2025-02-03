From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Mon, 03 Feb 2025 21:36:58 +0000
Message-ID: <302688.c2632130808@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2632130808
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `programs.ssh.package = pkgs.opensshWithKerberos;` does not work for me, because this does not propagate to the hundreds of packages that have `openssh` as a dependency. The only way to do this is a mass-rebuild.

> Maintainer of OpenSSH: https://cybervillains.com/@djm/112192735215160932

But this is about supply chain attacks and not about the security of Kerberos in itself. Also, if that was actually a concern, then OpenSSH would vendor all their dependencies, which they don't do, so this is all just meaningless security theater driven by the momentary scare of the xz-utils incident.
