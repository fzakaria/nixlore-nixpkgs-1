From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: pass user fonts and icons
Date: Fri, 21 Feb 2025 02:12:27 +0000
Message-ID: <355523.r2631656403@nixpkgs.nixlore.dev>
In-Reply-To: <355523@nixpkgs.nixlore.dev>
References: <355523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355523#pullrequestreview-2631656403
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against this PR as it basically only helps people who use home-manager and surprises anyone who uses `nix-env`/`nix profile`.
Also, I'd say this whole patching business is the wrong approach.
The only reason the NixOS paths needed patching in is because it doesn't follow FHS; HM or whatever else can easily follow FHS here.

If anything there should be a PR to HM instead to add whatever module(s) are needed, or you can create a module in your own config in any case to link files to the right locations.
