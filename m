From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Fri, 26 Jul 2024 13:46:32 +0000
Message-ID: <329657.c2252803365@nixpkgs.nixlore.dev>
In-Reply-To: <329657@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#issuecomment-2252803365
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I suggest to make it possible to configure multiple servers? My use case is to have multiple environments (dev, staging, production) on one host and I like to have an instance for each.

I already have built something for a local project but didn't have time to work it out with all options and create a PR for it.

But here's my implementation: https://gist.github.com/RafaelKr/e9ac5850da8b674a92f0bf4bb5bb9b7f

Edit: I'm using systemd environment instead of CLI flags. It feels much cleaner to me as we don't have to concatenate the strings which possibly could lead to Shell Argument Parsing issues when the arguments contain spaces or quotes or similiar.
Edit 4: Sorry, I didn't see the `cli.toGNUCommandLine`. So it's debatable, I don't know what the nixpkgs convention is there.

Edit 2: I made the webroot configurable as in my project I'm exposing mailpit via nginx on a password protected route.

Edit 3: Maybe we want to add some top-level options later to specify defaults, so we may put the options one level deeper. E.g. `services.mailpit.instances.<name>`
