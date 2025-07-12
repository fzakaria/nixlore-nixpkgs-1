From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: allow Frigate service nginx backend to listen on a different IP/port
Date: Sat, 12 Jul 2025 21:16:36 +0000
Message-ID: <424681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424681
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it stands, the frigate service's nginx backend config impl on nixpkgs forces all ports to listen on `127.0.0.1`. In some network configurations, this is unsuitable (e.g., when building a backend allowing multiple services to communicate seamlessly over a VPN network device.)

Relevant code:

https://github.com/NixOS/nixpkgs/blob/10e687235226880ed5e9f33f1ffa71fe60f2638a/nixos/modules/services/video/frigate.nix#L230-L242

While I'm aware the frigate upstream has... made some unusual choices, with regard to their architecture, it doesn't look to my eyes like this ought to limit what port the frigate `upstream` directives listen on.

It would be helpful to have the ability to override these `upstream` directives -- both individually and as a group, so that `nginx` _only_ listens on the devices/ports that are needed.

Relevant maintainers:

@mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424681
