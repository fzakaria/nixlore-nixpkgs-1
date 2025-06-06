From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Fri, 06 Jun 2025 12:39:48 +0000
Message-ID: <407768.c2949144423@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2949144423
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be concerned this is a footgun as proposed. If we want to allow changing `db_path`, then we need to ensure it gets added to BindPaths if not the default of `/var/lib/kanidm`. This increases the logic in this already non-trivial module, but seems necessary to make the proposed change.

I agree there's a lack of consistency across modules, but RFC+implementation+enforcement of some soft of standardization would be a long and painful project for anyone to undertake. I wouldn't discourage it, but that is the reality.
