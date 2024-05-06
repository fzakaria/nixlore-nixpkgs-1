From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Mon, 06 May 2024 07:30:14 +0000
Message-ID: <303905.c2095356403@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2095356403
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been 3 weeks since I've first created this PR, and 3 weeks both the pro and anti sides have been arguing whether this PR should or shouldn't be backported. 3 weeks of valid arguments that however, didn't convince either side and may never do so. Thus, I will get my hand dirty and close this PR, but before you all driving mad, I would like to explain the reasons behind my move.
First and foremost even though I'm on the pro side, I can't neglect risicle's arguments about the stability risk that it implies. Secondly, we are now 25 days before the release of `24.05` (as of writing). The time to successfully backport, get Hydra to propagate the change to the actual stable channel... will just make the change pop into stable for a couple of days before being deprecated. Therefore, we're just taking the risk of backporting bugs for few days of convenience for the few appflowy users aware of this PR. Then, as I've somehow already said, It's just a matter of time before every user get the latest and greatest version of applowy without comprising the stable branch due to the `24.05` release.

For those of you (👋 mobsenpai & JohnRTitor) who wants to use applowy latest version before the `24.05` release, you can import the package from unstable, as risicle proposed many times in this thread.

1. If you're using the _old school way_ of configuring nixos, just follow the answer in this thread `https://discourse.nixos.org/` `t/installing-only-a-single-package-from-unstable/5598` (sorry for link formatting, but I hope this will prevent the discourse bot from linking back this PR to the forum thread)
2. If you're using the _cool kid way_ of configuring nixos 😉, a.k.a using nix flake:
   1. Add nixpkgs unstable as a new flake input
   2. Propagate the untable nixpkgs version as an additional argument to your nixosSystem declaration, like so (⚠ this is a simplified code snipet),
      ```nix
      outputs = {nixpkgs-unstable, <your other args>, ...}: {
        nixosConfiguration.myNixosConfig = nixosSystem {
          ...
          extraSpecialArgs = {
            pkgs-unstable = import nixpkgs-unstable {
              ...
              system = ...;
            };
          };
        };
      };
      ```
   3. Just install your package from the unstable branch as you would normally do, but rather than using `pkgs.appflowy`, use `pkgs-unstable.appflowy` instead.

Thank you all for your involvement in this PR and I am sorry for the wasted time caused by its review :heart:
