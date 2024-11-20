From: "Luminger" <Luminger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Wed, 20 Nov 2024 10:52:29 +0000
Message-ID: <344901.c2488251820@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2488251820
X-GitHub-Login: Luminger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the observed behavior was caused by an accidental creation of `/var/run` symlink before the boot process had a chance to create the symlink in the first place.

I'm not sure where this symlink is created during boot, but it would be great if a failing `ln` would result in a warning at boot. It's rather subtle that `/var/run` is a directory when it actually should be a symlink.

@picnoir Do you happen to know where the symlink is created? I'm happy to send a PR for the proposed warning :)
