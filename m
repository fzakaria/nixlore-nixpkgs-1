From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Sat, 12 Jul 2025 19:32:02 +0000
Message-ID: <389055.c3065995991@nixpkgs.nixlore.dev>
In-Reply-To: <389055@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#issuecomment-3065995991
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange Woo you are throwing some wild accusations here... I don't even know what I did wrong causing you to drop your maintainership in #368919. My first contribution to caddy package/module was in #358586 (review) and #368657 (some doc related changes). After those two, I only have [update related](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+caddy+author%3Astepbrobd+is%3Aclosed+) changes to caddy. I'm not sure how these generic changes (dare I say) might've triggered you, and claim:

> And things continue to go downhill in nixos/caddy and pkgs.caddy.

This PR started later than #368919 so probably unrelated to you stop maintaining caddy unless you are a time traveler? I'm always respectful when contributing here, do you mind sharing your side of the story, and why the confrontational tone?

On the technical side, this might've been a bad patch. But isn't this the point of code reviews? I'll take a look into your suggestions and make this PR better for sure, but please, let's not make our fellow contributors feel uncomfortable.

> You are only covering a single way to specify a Caddyfile configuration offered by module. There are 2 more, one of which is JSON and the other can be virtually any configuration format.

Caddy's json adapter configuration is [guarded](https://github.com/NixOS/nixpkgs/blob/3546e59acc79b81c673947ae859ec64f68c6c7a6/nixos/modules/services/web-servers/caddy/default.nix#L44L46) under `services.caddy.settings`. The new `services.caddy.admin` knob shouldn't affect users using the json adapter. But I'll look closer in case I missed anything.

> You are placing this admin unix socket in /var/lib/caddy partly to prevent any arbitrary user on the system to connect to that, and yet /var/lib/caddy has extremely open permissions. This location is arbitrary and should not be in StateDirectory=. Systemd has RuntimeDirectory= for this. What's saving your ass here is that unix sockets in Caddy default to 0200 since v2.7.0.

Will take a closer look and address in the coming weeks.
