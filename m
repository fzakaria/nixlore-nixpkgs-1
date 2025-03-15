From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Windmill 1.410.3 -> 1.474.0
Date: Sat, 15 Mar 2025 15:14:58 +0000
Message-ID: <387629.c2726731962@nixpkgs.nixlore.dev>
In-Reply-To: <387629@nixpkgs.nixlore.dev>
References: <387629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387629#issuecomment-2726731962
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, running the open source build for the server is painful. I explicitly run the docker container for the UI and frontend interactions**. The open-source package is only good for workers (even then there are limitations). Not native-workers and not server.

There have been features removed from the open-source repository, (calling it what it is) a rugpull common to startup companies figuring out the income model based on open-source services. This new release has less available features than the previous and earlier versions in nixpkgs. **I should have mentioned that**
It could be worse, but newer releases of the open-source edition keep coming out which should have disclaimers.

The only robust solution is for the windmill devs to maintain their own nix binary caches for their releases including all code (like docker for now). All other solutions will contain lots of source code patches. The devs know about nix, hence the flake and devshell, but the nix community lacks a visibly documented and easy setup guide to configure and maintain your own public binary cache. Interpreting the communication archives they are open to the idea on condition that it should not require much time investment to keep the cache running.


**To be complete;
1. I run their docker release for the frontend, the nixpkgs version can be used to match the docker version
1. I only run the binary from nixpkgs in worker mode services
1. I have custom (bind)mounting and symlink configuration to fix broken language caches due to automated /tmp cleanup by systemd-tmpfiles

My intention is to upstream the changes for 3. but this configuration is an horrific mess due to the hardcoded dependency on "/tmp". Writing out this reply makes me think I'd rather apply sources patches to the paths than keep iterating on broken out filesystem paths.
