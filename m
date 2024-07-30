From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 07:19:10 +0000
Message-ID: <331017.c2257646701@nixpkgs.nixlore.dev>
In-Reply-To: <331017@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#issuecomment-2257646701
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 👍🏻 for removing the deprecated attributes, it's time
- 👎🏻 for removing `aliases.nix`
- How about we replace the comparison in pytorch with a comparison between `cudaPackages.cudaVersion`s? The motivation of the check was to ensure people overriding one package (magma) don't forget to override the other. For simple cases, testing `cudaVersion` would be enough, and for more complex cases well people have to take care. The package set comparison is super annoying because it needlessly forces evaluation

I'd also maybe start with the last item and check if there are any other components forcing evaluation to reach the traces.
