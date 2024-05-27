From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp only binding to ipv6 and not using port settings from ini
Date: Mon, 27 May 2024 14:31:46 +0000
Message-ID: <304855.c2133605072@nixpkgs.nixlore.dev>
In-Reply-To: <304855@nixpkgs.nixlore.dev>
References: <304855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304855#issuecomment-2133605072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. the port variable ought to be a string and be used to patch the ini (not passed to the cli)

I agree with that but that would require a bigger rewrite of the module. Right now the overrides are for the config files are created in a complicated way and they should be converted to just freeform settings, probably in an ini format.

Could you open a PR for that? Otherwise I would mark this point as wont-fix.



> * then one could just use ini syntax directly like `services.xrdp.port = "tcp://:3389";`

please test #315101

> * the service should use the /etc/xrdp ini files

Yeah true but that falls under my first comment.



> 4\. by default the service should bind to both ipv4 and 6

is also fixed in my PR
