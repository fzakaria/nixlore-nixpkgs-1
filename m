From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.cron-descriptor: update, add pypaHooks, drop "setup.py test"
Date: Wed, 31 Jul 2024 19:12:54 +0000
Message-ID: <331241.rc1698988111@nixpkgs.nixlore.dev>
In-Reply-To: <331241.rc1698260891@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev> <331241.rc1698260891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241#discussion_r1698988111
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -1,32 +1,34 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "cron_descriptor";
> -  version = "1.4";
> +  version = "1.4.3";
> +  pyproject = true;
> +  build-system = [ setuptools ];

But we seem to bike shed over those kind of things - see this thread among anothers. 

So if it's something that's important enough to request changes in otherwise okay PRs it should at least be written down at a linkable location (ideal would be linting later on). 

But otherwise this is very prone to cargo cult different bits of arcane knowledge among more regular contributors while making it close to impossible for newcomers to get this right without manual back and forth, just by reading docs & contribution guidelines.

Also: what's the supposed order of all the other attributes, left out of your list?
