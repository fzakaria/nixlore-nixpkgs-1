From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Tue, 09 Jul 2024 20:45:57 +0000
Message-ID: <318188.c2218700696@nixpkgs.nixlore.dev>
In-Reply-To: <318188@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#issuecomment-2218700696
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rolfschr I have seen some people use bind mounts to get around the datadir-not-in-var-lib issue in a nice way, but I'm not sure how well it plays together with `DynamicUser`. Maybe have a look at [`nixos/modules/services/audio/gonic.nix`](https://github.com/NixOS/nixpkgs/blob/e8d0a51d9aa7cf6bb72c3bcc2a106de2d2e7ad46/nixos/modules/services/audio/gonic.nix#L51-L69)? They seem to have gotten it working.

I believe you should be able to do something like `BindPaths = [ "${datadir}:/var/lib/<servicename>" ];` and have systemd bind mount the directory with read+write permissions despite the dynamic user, but I am not confident this works as expected.

Also, regarding the jetty settings: how does the application react to having a completely commented out configuration? Maybe we could make an absolutely minimal set of defaults and add it to a `jettySettings` option with freeformType `iniWithGlobalSection` so that people can extend and override to their hearts content? That would mean overriding the package to always overwrite the file.
