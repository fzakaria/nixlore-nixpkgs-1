From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 19 Feb 2024 17:35:29 +0000
Message-ID: <286522.c1952932829@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1952932829
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether you want pull requests to this branch or not, but at the moment, plasma-nm doesn't currently have openconnect in the buildInputs which whereas it is included in plasma5. All that needs to be done in this case is openconnect and qt6.qtwebengine need to be added to the build inputs. I'm assuming package script generator doesn't include optional packages(Which is probably a good thing, but might cause issues like this over all the kde packages)? 


There are a couple other of nonkde inputs in the plasma5 plasma-nm that aren't included in the current derivation if you want to add those too https://github.com/NixOS/nixpkgs/blob/5adb86fdf90314e7d008ebdf46882cd676dc612c/pkgs/desktops/plasma-5/plasma-nm/default.nix
