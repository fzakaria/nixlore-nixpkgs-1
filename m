From: "philmichel" <philmichel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Fri, 18 Apr 2025 23:25:18 +0000
Message-ID: <386060.c2816343837@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2816343837
X-GitHub-Login: philmichel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all and @MakiseKurisu

Is anyone else getting apparmor parser errors when apparmor.service is supposed to start? I'm on unstable and I get:

`apparmor_parser[4970]: AppArmor parser error for /nix/store/9jmxvvd63cg0y4b3rq1hnwbpl7wk09ar-incusd in profile /nix/store/9jmxvvd63cg0y4b3rq1hnwbpl7wk09ar-incusd at line 9: Lexer found unexpected character: '<' (0x3c) in state: INITIAL`

This seems to be line 9 in the incusd.profile committed with this PR:
```
# This profile allows everything and only exists to give the
# application a name instead of having the label "unconfined"

abi <abi/4.0>,
include <tunables/global>

profile incusd /nix/store/20bz13mk18pc2l8gspba4j3zicmb0y1s-incus-6.11.0/bin/incusd flags=(unconfined) {
  userns,
  </var/lib/incus/security/apparmor/cache>
  </var/lib/incus/security/apparmor/profiles>

  # Site-specific additions and overrides. See local/README for details.
  include if exists <local/incusd>
}
```
@broizter  seems to have had the problem on 24.11, but it's occurring for me on unstable as well. Are your apparmor.service coming up fine?

Thanks!
