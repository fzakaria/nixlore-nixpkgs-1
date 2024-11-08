From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Fri, 08 Nov 2024 20:21:02 +0000
Message-ID: <354513.c2465688721@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2465688721
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be completely honest with you, this is a very bad decision. **nix-ld** was designed to help simplify the execution of apps that would require some form of wrapping/rebuilding to work in Nix/NixOS. It's a great tool to use when you want to avoid headaches, but you've genuinely used it too far. NixOS is _not_ intended to be used in this manner, because youre really just fighting NixOS to work in an FHS-compliant manner when it does everything against that principle. At this point you would generally be better off using a standard FHS distro and avoiding Nix/NixOS entirely.

I dont mean this in a disrespectful way at all, just want to point out that this is really making more work for you than its worth, and would cement a very bad practice for _NixOS_ users by encouraging this usage. You're practically ditching all the benefits of NixOS and Nix by proxy, to try and make FHS-compliant things work this way. It's really no different than just using any other distro with its package manager.

I should also add I'm very against this type of addition, it encourages people to just set and forget nix-ld, which is _not_ a practice NixOS users should get comfortable with.
