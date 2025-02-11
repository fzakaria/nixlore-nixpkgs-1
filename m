From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 11 Feb 2025 16:48:34 +0000
Message-ID: <373576.c2651423761@nixpkgs.nixlore.dev>
In-Reply-To: <373576@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#issuecomment-2651423761
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> considering that the API key isn't really secret that way

I _highly_ disagree with that assessment: exposing the API key leads to trivial auth bypass, which for software like Sonarr would be very bad news for the user (probably leads to a ruined ration + being banned due to essentially leaving Sonarr open).

It _is_ a secret, and should be handled as one: ideally NixOS as a whole wants to (eventually) move towards more usage of `LoadCredential` and less environment variables, but those are still much better than exposing the (non-encrypted) secret in the Nix store or in the configuration.
