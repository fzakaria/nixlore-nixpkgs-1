From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 19 May 2025 16:38:35 +0000
Message-ID: <406725.c2891644485@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2891644485
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configurable `user` and `group` settings for the NordVPN module. NordVPN in its source code verifies that the cli user belongs to the `"nordvpn"` group - this group name is hardcoded. To fix this I had to patch the source to use the configured group that was passed to the module. I also added tests covering all combinations of specifying `user` and `group`. Manually verified that all four combinations successfully connect to the VPN using both technologies - nordlynx and openvpn.

Added the NordVPN module documentation to the NixOS wiki. Verified that it renders correctly via `nix-build nixos/release.nix -A manual.x86_64-linux`.
