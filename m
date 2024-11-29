From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: re-sign IPA modules after fixup
Date: Fri, 29 Nov 2024 14:51:52 +0000
Message-ID: <353336.c2507964631@nixpkgs.nixlore.dev>
In-Reply-To: <353336@nixpkgs.nixlore.dev>
References: <353336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353336#issuecomment-2507964631
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a heavy rebuild count but this is a pretty significant bugfix for desktop users, so targeting master is warranted IMO.

current experience for me on master is that pipewire/libcamera based applications (e.g. gnome `snapshot`) don't work. but v4l2 camera viewers like `megapixels` _also_ don't work -- unless i manually stop pipewire/wireplumber. presumably unsigned IPAs break libcamera in such a way that pipewire _partially_ reconfigures the devices, fails, and then leaves them in a broken state. so my camera is effectively unusable by _any_ method, unless i disable pipewire.

cherry-picked this PR and re-deployed my system: everything built fine, cameras are working again.
