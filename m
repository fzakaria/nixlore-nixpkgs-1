From: "nikitabobko" <nikitabobko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.9.0-beta
Date: Mon, 01 Apr 2024 10:44:31 +0000
Message-ID: <299099.c2029566383@nixpkgs.nixlore.dev>
In-Reply-To: <299099@nixpkgs.nixlore.dev>
References: <299099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299099#issuecomment-2029566383
X-GitHub-Login: nikitabobko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I opted to pull from built binaries as the build process is a complex one with some swift dependencies that I couldn't work through after a full days effort

Feel free to describe problems you faced in a new issue https://github.com/nikitabobko/AeroSpace/issues/new The process of building shouldn't be complex. GH actions builds AeroSpace without any problems https://github.com/nikitabobko/AeroSpace/actions/runs/8502224571

But besides the issues with the build setup, building the binary in nix has other flaws. I sign the binary with my private key which is needed to retain macOS accessibility permission across updates (unsigned binaries will re-request the accessibility permission on every update)
