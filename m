From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: Fix Darwin builds.
Date: Tue, 15 Apr 2025 20:48:07 +0000
Message-ID: <398755.c2807462574@nixpkgs.nixlore.dev>
In-Reply-To: <398755@nixpkgs.nixlore.dev>
References: <398755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398755#issuecomment-2807462574
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static linking reduces the output closure size as the package will no longer depend on glibc, etc. It also allows nix to be used as a build tool without relying on nix for the resulting binaries. I think there are still benefits to static linking.

That said, Darwin doesn't support static linking so I'm surprised this wasn't a problem. Also, checking x86_64-linux on master, the binaries aren't statically linked so this isn't providing the intended result as-is.
