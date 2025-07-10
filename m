From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Thu, 10 Jul 2025 21:52:17 +0000
Message-ID: <422909.c3059217975@nixpkgs.nixlore.dev>
In-Reply-To: <422909@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#issuecomment-3059217975
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @diogotcorreia I've rebased and incoroporated your suggestions.

* webmail was already upgrade merged https://github.com/NixOS/nixpkgs/pull/420360  (I'm not sure if the webmail version on nixpkgs master is compatible with the previous stalwart-mail release that wasn't bumped yet)
* stalwart itself will receive a new release "this week" https://github.com/stalwartlabs/stalwart/issues/1760#issuecomment-3049858207 so I've dropped the upgrade commits again
* I've dropped `spam-filter.auto-update = lib.mkDefault false;` again as you've pointed out is already a default and if you just enable this option through the config users would see this warning https://stalw.art/docs/configuration/overview/#local-and-database-settings - maybe there are some things for future improvements to the modules that would optionally automatically expand the `config.local-keys` or maybe these options are most advisable managed through something else?
* commits are squashed, reorganized, ...
