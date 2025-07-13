From: "1randomguy" <1randomguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Sun, 13 Jul 2025 19:36:49 +0000
Message-ID: <423898.c3067261956@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#issuecomment-3067261956
X-GitHub-Login: 1randomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for taking time to go through my proposal. 

The main problem of `services.ddclient.extraConfig` is that it doesn't allow piping in files, which is not really an option when dealing with secrets, so the only real "escape hatch" in my case is using `services.ddclient.configFile`, but it overrides all of the config, which partially negates the point of having a module in the first place.

Having a `secretApiKeyFile` would also work for me (it'd have to be accompanied by a `apiKey` option for the public one though for consistency). As far as I can tell from scrolling down the list of protocols on https://ddclient.net/protocols.html it looks like all other protocols use a username/password combination. The reason that I proposed `secretFile` is that I'm not all to familiar with ddclient and the different dyndns providers, so providing a more generic option would automatically support whatever secrets might be required for other protocols now or in the future.
