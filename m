From: "double-daruma" <double-daruma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/caddy: Secure admin API
Date: Tue, 11 Mar 2025 16:43:18 +0000
Message-ID: <389016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389016
X-GitHub-Login: double-daruma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Caddy admin API is *insecure* by default by exposing the admin API over HTTP on localhost. If the default configuration is not changed, any user on the system can change the Caddy configuration arbitrarily, making Caddy always vulnerable to SSRFs and always  insecure in the presence of other users.


# A possible Solution
The default Caddy config in NixOS could be changed to use a unix socket instead.
Also there appears to be an environment variable that controls the default behavior (https://github.com/caddyserver/caddy/issues/5317). Setting this in the systemd unit might be sufficient to use a unix socket while still making it easily possible for users to overwrite this.

>  Linux package maintainers [...] could make the decision to set a different value for this environment variable to give users better security by default without users having to explicitly configure their admin address to use a Unix socket

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389016
