From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Wed, 23 Oct 2024 08:29:02 +0000
Message-ID: <349734.c2431295305@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2431295305
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are good arguments, and I fully agree. I didn't consider that just upgrading all inputs automatically could be a breaking change. Your workflow seems reasonable and I'm sure you're not the only one who uses autoUpgrade like this.

> Hence I would suggest to implement option 1 & 3 in nixos-rebuild and then change the systemUpgrade module to append the new --update-all-inputs option when a new module option (e.g. .updateFlakeInputs) is enabled.

Okay I like adding `.updateFlakeInputs`, how about it can be either `"none"`, which is the default and the same behavior as now, an array of the inputs to update, or `"all"`, which then triggers the `--update-all-inputs` flag?

This seems like it would tick all the boxes and be easy to use and discover.
