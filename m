From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Mon, 17 Mar 2025 19:53:16 +0000
Message-ID: <370444.c2730675154@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-2730675154
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would this method also support templating techniques like https://github.com/Mic92/sops-nix#templates or https://github.com/jhillyerd/agenix-template?

@KiaraGrouwstra, I believe the way you'd do this with vars is to define a secret (the "templated secret") that depends on other secret(s). That alone wouldn't give you a templating language like in the examples you've linked to (I think that's out of scope here), but you could then invoke your preferred templating language when generating the "templated secret".

I don't think this PR has support for dependencies between vars. I'm not sure if the plan is to add that to this PR, or do it in a subsequent PR.
