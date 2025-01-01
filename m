From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Wed, 01 Jan 2025 20:09:11 +0000
Message-ID: <370003.c2567131199@nixpkgs.nixlore.dev>
In-Reply-To: <370003@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#issuecomment-2567131199
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed the problem and confirmed that this fixes it.

It would be nice if the NixOS test had detected this situation. Right now it succeeds even though the unit is in a exit loop. `wait_for_unit` apparently succeeds. Maybe because it comes up successful, then only exits a moment later.
