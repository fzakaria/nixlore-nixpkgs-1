From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing user service doesn't inherit system options
Date: Fri, 30 Aug 2024 21:31:50 +0000
Message-ID: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I configure services.syncthing it works as intended but I would like to instead of using the system service, enable user services.
But if for ex. I set guiAddress = "0.0.0.0:8384"
the user service is still set to 127.0.0.1:8384

Steps:
1. add `services.syncthing = { enable = true; guiAddress = "0.0.0.0:8483" };`
2. cat /etc/systemd/user/syncthing.service
3. cat /etc/systemd/system/syncthing.service
4. notice the difference in options

The user services should still be configurable in services.syncthing.X

@Denperidge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338480
