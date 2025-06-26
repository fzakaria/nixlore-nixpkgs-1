From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/drupal: enhanced module testing
Date: Thu, 26 Jun 2025 18:00:54 +0000
Message-ID: <420301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420301
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Drupal module for NixOS has some very basic tests that check if the supporting server architecture is running. In particular, it looks to see if the MYSQL service, PHP-FPM service,and webserver are running when the module is enabled.

However, it doesn't actually check if the Drupal install worked properly or if certain key server features are working.

Ideally, we should have a testing routine that:

- Tests each of the available webservers is working, not just nginx
- Tests that http and https protocols are configured correctly
- Tests virtualhosts
- Tests that the install.php page gets served properly (meaning that, the Drupal install worked)
- Tests that the install.php workflow has no errors (meaning that the module configuration works)
- Other tests as needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420301
