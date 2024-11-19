From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Tue, 19 Nov 2024 04:00:31 +0000
Message-ID: <355111.r2444234720@nixpkgs.nixlore.dev>
In-Reply-To: <355111@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#pullrequestreview-2444234720
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if I were you, I'd have the package copy those systemd units from the source tree into `$out`, patch up the paths to point to the nix store paths, and use `systemd.packages = [ pkgs.amazon-ec2-net-utils ];` rather than duplicating the units in nix.
