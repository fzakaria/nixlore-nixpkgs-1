From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ida-free: Revert to 8.4
Date: Tue, 08 Jul 2025 22:39:28 +0000
Message-ID: <423644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423644
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of #410795, `ida-free` now has a `requireFile` dependency, which means we cannot so easily install it. This makes sense as a result of licensing changes with the introduction of version 9.0, from version 8.4 (#382513).

However, version 8.4 still retains the simpler licensing model (users are not required to create an account) in order to download the software. Prior to the first run, users agree to the license (e.g., no commercial use is allowed), and the program starts up.

See https://web.archive.org/web/20240927064229/https://hex-rays.com/ida-free/, with a download available at https://web.archive.org/web/20240927064229/https://out7.hex-rays.com/files/idafree84_linux.run.

I propose that we just entirely revert to version 8.4, or separately maintain an additional `ida-free_8_4` package if that is preferable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423644
