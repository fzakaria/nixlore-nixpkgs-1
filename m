From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Mon, 03 Feb 2025 22:09:14 +0000
Message-ID: <302688.c2632230575@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2632230575
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm counting 112 packages that (probably) depend on `openssh` (on NixOS 24.11)
```
$ find pkgs/ -iname '*.nix' -type f -not -iwholename 'pkgs/top-level/*' | xargs grep -l openssh | wc -l
112
```
The most prominent example is probably Git and as you know there are like a thousand packages that depend on Git.

Making those packages depend on `programs.ssh.package` doesn't really solve the problem, no? This will still cause mass-rebuilds when `programs.ssh.package` deviates from the default. Not to mention that  `programs.ssh.package` is not available to derivations in `pkgs/`.

Wouldn't it have been a better compromise to introduce an `opensshWithoutKerberos` package and set `services.openssh.package` to that by default? Then the attack surface on the server is reduced, while the client is still able to login to other systems that do require these other authentication methods. And if I need Kerberos on the server I only have to change the package in a single place without forcing a mass-rebuild.
