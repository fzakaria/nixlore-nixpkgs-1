From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: disable DynamicUser
Date: Mon, 11 Dec 2023 15:57:44 +0000
Message-ID: <271751.c1850367319@nixpkgs.nixlore.dev>
In-Reply-To: <271751@nixpkgs.nixlore.dev>
References: <271751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271751#issuecomment-1850367319
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think merging this now is fine and adding such an abstraction to switch to `LoadCredential` and `DynamicUser` is still desirable unless there is some other reason for this exporter to have a regular named user.

Alright, I've rebased onto master and will start working on adding an abstraction for `LoadCredential` soon.

> And just to mention this: while using a solution like sops-nix is straight forward in the third approach outlined above, users still stuck on nixops with `deployment.keys` need to resort to `SupplementaryGroups` (or something similar) to manually add the exporter service to [the `keys` group](https://github.com/NixOS/nixops/blob/master/nix/keys.nix#L75-L85) by default. In such a context `LoadCredential` is great because the secret needs to be accessible only to root.

Good point, especially in a case like that it sounds like this would be a great improvement.
