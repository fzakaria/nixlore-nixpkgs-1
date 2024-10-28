From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Mon, 28 Oct 2024 18:59:41 +0000
Message-ID: <350737.c2442389819@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#issuecomment-2442389819
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for giving insights about the different supported formats.

i honestly dislike the extra maintenance burden for having extra nix definitions. Also its a bit contrary of the Part 2 suggestions of [RFC0042](https://github.com/NixOS/rfcs/blob/f557e0736e3110f49df16de76ca2185ef43e116f/rfcs/0042-config-option.md#part-2). 
I like the freeFormFormat that the vmagent module currently applies and think using that also for configuring the scraper of a single node vm is a preferable option.
It totally lacks the verification (i guess we all agree on that). Both vmagent binary and victoriametrics binary do have a `--dryRun` Flag that verifies the given configuration. Other modules also do similar actions (e.G. [alarm-manager](https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/nixos/modules/services/monitoring/prometheus/alertmanager.nix#L9) or [atticd](https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/nixos/modules/services/networking/atticd.nix#L15)).
Is it okay to just use that? That would also raise all errors of an invalid config file and does not add the extra code to maintain our own set of config definitions, that we need to maintain in sync with VM.
