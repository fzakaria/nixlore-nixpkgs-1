From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 11 Feb 2025 17:01:20 +0000
Message-ID: <373576.c2651469836@nixpkgs.nixlore.dev>
In-Reply-To: <373576@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#issuecomment-2651469836
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > considering that the API key isn't really secret that way
> 
> I _highly_ disagree with that assessment: exposing the API key leads to trivial auth bypass, which for software like Sonarr would be very bad news for the user (probably leads to a ruined ration + being banned due to essentially leaving Sonarr open).
> 
> It _is_ a secret, and should be handled as one: ideally NixOS as a whole wants to (eventually) move towards more usage of `LoadCredential` and less environment variables, but those are still much better than exposing the (non-encrypted) secret in the Nix store or in the configuration.

I think you misunderstood what I meant! I was agreeing with you - I was saying that setting it via environment variables is not better than what was being done here, which was using a pre-exec script to load the key from a file (that could come from e.g. agenix) and replacing it in the config file that sonarr reads (which by that point would only be accessible by sonarr itself). I definitely do agree that exposing the API key in the nix store is bad and should not happen.
