From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Wed, 29 May 2024 14:33:01 +0000
Message-ID: <308801.c2137568764@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2137568764
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur 

First: Great. I think the Perl-written key parts of NixOS are some of the weakest parts of it: Very difficult to read/understand, very easy to footgun.

Now just [`install-grub.pl`](https://github.com/NixOS/nixpkgs/blob/b1eff03c35aa7c90ab3a4d9f6ef297dae5fba37b/nixos/modules/system/boot/loader/grub/install-grub.pl) has to go!

Next:

I recommend to make the following improvements to make this whole thing more likely to succeed:

* Add a `README.md` to [`pkgs/by-name/sw/switch-to-configuration-ng/`](https://github.com/NixOS/nixpkgs/tree/e1c79563c7a864b86135b77c2d96b598021ea6df/pkgs/by-name/sw/switch-to-configuration-ng) that explains the project's goals, design, and usage instructions. I had to dig up this PR to figure out what the hell `switch-to-configuration-ng` is that I found mentioned in some newer issue.
* Create a NixOS maintainers team for people who are interested in this, which can be pinged on issues.
* Add to the beginning of [`switch-to-configuration.pl`](https://github.com/NixOS/nixpkgs/blob/b1eff03c35aa7c90ab3a4d9f6ef297dae5fba37b/nixos/modules/system/activation/switch-to-configuration.pl) a comment:

  ```perl
  # Note there is a new alternative implementation "switch-to-configuration-ng"
  # that aims to be compatible with this one for now.
  # If you make changes here, consider making them there as well or
  # let the maintainers (INSERT TEAM NAME CREATED ABOVE), so they can mirror them.
  # While that's not required, it would certainly be helpful.
  ```
