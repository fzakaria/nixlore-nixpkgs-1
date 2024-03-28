From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 11:58:44 +0000
Message-ID: <296679.r1965647487@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#pullrequestreview-1965647487
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice work @bhankas I think we are almost there.

I made a few comments to the PR.. but I also have some further suggestions. I coded them up and pushed them to [my nixpkgs ocis branch](https://github.com/Ramblurr/nixpkgs/commit/70b2ee9c1274c5a123c13687b3b883678403c2c6)

In particular the changes I'm suggesting:

* In the nixos test file: use headless firefox to sign in using a username + password and loading the main ocis dashboard screen. This better verifies that ocis is actually running and working
  *  I'm so amazed how fast and simple the nixos integration tests are.. it's really awesome
* Adds a `ocis-init.service` to run `ocis init`, optionally with a `cfg.adminPasswordFile` to set the admin password (otherwise it is randomly generated and spit out into the journal)
* Adds systemd hardening options to the systemd services
* Fixes the other issues I mentioned in the PR review

Finally: I hope I'm not stepping on your toes or anything by suggesting such a big change like this. Feel free to copy the changes into this PR, no need to credit me.

I'm also happy to be added as a maintainer if you want. 

My plan this week was to submit a nixos module for ocis, so it's nice we are able to collaborate on it together.
