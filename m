From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --sudo --ask-sudo-password fails with sudo-rs
Date: Sun, 05 Jan 2025 15:59:32 +0000
Message-ID: <371156.c2571672033@nixpkgs.nixlore.dev>
In-Reply-To: <371156@nixpkgs.nixlore.dev>
References: <371156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371156#issuecomment-2571672033
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give more context:

- https://github.com/trifectatechfoundation/sudo-rs/issues/842#issuecomment-2068868355
- https://github.com/trifectatechfoundation/sudo-rs/issues/842#issuecomment-2068984678

It seems upstream thinks this is a security misfeature. I don't think they're correct even if the implementation by sudo is dubious (I concur that doing a regex for the PAM and replacing it is not the best way to do so, but not sure if there is a better solution here), because there are valid use cases where replacing the prompt is necessary like the one used in `nixos-rebuild-ng`, and also I don't think there is any way that a program is in a position to manipulate a sudo prompt and they couldn't already do other malicious things.
