From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentofu: patch plugins to use opentofu plugin registry
Date: Sat, 30 Nov 2024 20:36:26 +0000
Message-ID: <358522.c2509208246@nixpkgs.nixlore.dev>
In-Reply-To: <358522@nixpkgs.nixlore.dev>
References: <358522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358522#issuecomment-2509208246
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break use of `mkProvider` in `pkgs.opentofu.withPlugins`, because now `mkProvider` produces an error that it doesn't have an `override` attribute. Maybe this needs to be tweaked so that it only attempts the override if the value actually has an override function? `actualProviders` is another attribute that is present but produces an error in the same way.
