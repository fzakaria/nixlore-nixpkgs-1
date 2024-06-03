From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Mon, 03 Jun 2024 12:54:50 +0000
Message-ID: <314440.c2145133671@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2145133671
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for all the work towards a radicle module.

I have one remark regarding the `settings` implementation. I would advise against creating options for each configuration value. This has shown in the past to have several drawbacks: high maintenance cost, excessively long configuration.nix man page, little informational value, migration issues. It would be best to leave the documentation of individual settings to the package's documentation (and even help create that instead of replicating it, here) and just implement the necessary bits to reliably set up the service on NixOS. This is precisely, why the settings option is just an attribute set to be converted into JSON. `checkConfig` is the better way to deal with the issue.
