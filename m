From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add trusted Docker network interface for Dependabot CLI
Date: Thu, 14 Dec 2023 21:59:39 +0000
Message-ID: <274311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274311
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Based on [this discussion](https://github.com/dependabot/cli/issues/192) it seems Dependabot CLI requires trusting the relevant Docker network interface. The simple way to do this is to set `networking.firewall.trustedInterfaces = [ "docker0" ];`. This is not ideal, because that interface is not only used by the Dependabot CLI. A better solution would be to use a uniquely named interface specifically for Dependabot CLI, and to trust that. Even this trust might have to be a separate flag which defaults to `false`, to improve the chances that the user reads the description of the setting and understands its impact before enabling it.

Open questions:

- Should we set up Dependabot as a `service` or `programs` option? Splitting into a service separate from the CLI seems like it would be the more elegant solution, but possibly more work.
- How to create a separate Docker network interface for Dependabot? As mentioned, this should improve security. If this can be implemented, it might not be necessary to create a separate flag to open the firewall, because the firewall change would be completely specific to Dependabot.
- Is it possible to prevent other Docker containers from using the Dependabot Docker network interface? This would improve security further.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274311
