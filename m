From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add KeePassXC program settings
Date: Fri, 14 Feb 2025 23:26:50 +0000
Message-ID: <262631.c2660467180@nixpkgs.nixlore.dev>
In-Reply-To: <262631@nixpkgs.nixlore.dev>
References: <262631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262631#issuecomment-2660467180
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so it seems a readonly config is out of the question.

That leaves two options:
* Patch out the warning - obviously this makes maintenance a nightmare, and at that point we're diverging from upstream in a way that they are not expecting
* Allow writing to the config, but clobber it on the next activation - this implies that either the config has to live in the home directory, or the config has to live in a global directory that's globally writable. It also feels extremely silly.

I don't think either option is great here, the latter might be workable in HM but not so in NixOS which is centred around system-level config (at least, for now). So, as keepassxc currently is designed, I would close this as "not feasible" in NixOS and recommend using some user-level configuration scheme to manage this.
