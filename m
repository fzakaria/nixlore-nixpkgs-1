From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Sun, 02 Jun 2024 05:20:47 +0000
Message-ID: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to 24.05, it appears that the ACME client (with the default infrastructure: security.acme/services.nginx.xxx.enableACME etc.) registers a new account for obtaining letsencrypt certificates. If you had CAA with account binding enabled on your domains, the certificate renewals will now fail.

If you are affected by the problem, here is how you can figure out the new account URI in order to update your CAA entries:
1. ls -l /var/lib/acme/.lego/accounts/ and take the most recent directory
2. cat /var/lib/acme/.lego/accounts/xxxxx/acme-v02.api.letsencrypt.org/email@example.com/account.json

This should probably be added to the release notes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316608
