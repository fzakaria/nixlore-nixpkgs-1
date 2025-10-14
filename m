From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 14 Oct 2025 20:44:57 +0000
Message-ID: <388463.c3403557753@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3403557753
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to manually add pigeonhole to environment.systemPackages and had to enable sieve for lmtp

@hesiod if I understand things correctly, adding `dovecot_pigeonhole` to `environment.systemPackages` fixed your issues with the option `sieve_extensions` not being recognized?

I still think having to add the plugin to `systemPackages` is the result of https://github.com/NixOS/nixpkgs/pull/387642, but you're correct that this should've surfaced earlier if you're on unstable...

anyways, it's difficult to conditionally add `dovecot_pigeonhole` `systemPackages` automatically because there's not one master toggle, sieve support can be enabled at several places, so I don't see an easy way to solve this in the dovecot module... open for suggestions of course
