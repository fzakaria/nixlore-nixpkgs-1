From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirikali: 1.5.1 -> 1.6.0
Date: Wed, 22 May 2024 12:32:05 +0000
Message-ID: <310323.rc1609866256@nixpkgs.nixlore.dev>
In-Reply-To: <310323.rc1598098390@nixpkgs.nixlore.dev>
References: <310323@nixpkgs.nixlore.dev> <310323.rc1598098390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310323#discussion_r1609866256
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
> @@ -1,80 +1,52 @@
> [...]
> -      cryfs
> -      encfs
> -      fscrypt-experimental
> -      gocryptfs
> -      securefs
> -      sshfs
> -    ]}''
> -  ];

> not all filesystems are bundled, when I only want one
> but I guess it is easier to use, when all filesystems are part of the pkg

To be clear, the wrapper does not “bundle dependencies” in the `sirikali` drv.  It does make them part of the closure (i.e. transitive dependencies) which does increase the total installed size, but I'm dubious this is a significant difference, especially contrasted against the likelyhood of user confusion.

If this is important to you, it's possible to add a parameter controlling which dependencies are added to `PATH` and override it to only have support for what you use.
