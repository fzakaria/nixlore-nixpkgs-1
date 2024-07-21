From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Sun, 21 Jul 2024 23:52:20 +0000
Message-ID: <328890.c2241820463@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2241820463
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this!

This adds a considerable amount of complexity, and I'm a little concerned about how it will hold up over time (as context, espanso is having [some growing pains](https://github.com/espanso/espanso/issues/1742) and may be having some [significant refactoring](https://github.com/espanso/espanso/pull/1963) in the near future).

As far as I can tell, `CAP_DAC_OVERRIDE` allows Espanso arbitrary read / write access to the entire filesystem; while there are some mitigations (https://espanso.org/docs/install/linux#adding-the-required-capabilities), the espanso team is in charge of wielding these responsibly.

As an alternative, it seems that we could just move the service to run as root (and likely implement some of the numerous systemd-level protections to keep services well confined) and have a **considerably** simpler service module that -- AFAICT -- has effectively the same security concerns, but would have the benefit of keeping its systemd "jail" even as the package is updated over time.

Assuming that espanso could (in theory) read / write / change any file on the entire system before lowering its effective privileges, what do you see as the advantage of keeping this a user service instead of system-level / root?
