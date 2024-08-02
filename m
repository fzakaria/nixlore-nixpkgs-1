From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Fri, 02 Aug 2024 10:11:43 +0000
Message-ID: <328890.c2265039622@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265039622
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Above I used cap_dac_override+eip to be on the safe side. Espanso originally only requires cap_dac_override+p (see "Adding the required Capabilities" in the [documentation](https://espanso.org/docs/install/linux/#wayland-compile)).

The capsets in the wrappers are a bit of a lie anyway (due to the weirdnesses I mentioned earlier it's impossible to simulate filecaps on the target file with a wrapper), so you're getting more than you asked for usually anyway.

I'll check whether the story you're painting is correct later, but it both sounds plausible and would explain the issue. Give me some time to think about the least weird way to deal with this.
