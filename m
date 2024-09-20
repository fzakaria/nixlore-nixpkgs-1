From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dangerzone
Date: Fri, 20 Sep 2024 12:46:26 +0000
Message-ID: <343002.c2363657175@nixpkgs.nixlore.dev>
In-Reply-To: <343002@nixpkgs.nixlore.dev>
References: <343002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343002#issuecomment-2363657175
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this package really doesn't like unusual filesystems. The image being used is pulled from a file which is looked up the same as all other resources... which means something like `current python's exe / ../../Resources/share/...`. Since the image-id is supposed to be generated/configured, I'm not even sure how that would be handled correctly.

Feel free to follow from https://github.com/NixOS/nixpkgs/commit/c8b07be300683c6f0198efde92785bbc4203b2fc
It installs correctly, but needs some kind of patch for the `image-id` file and possibly docker detection.
