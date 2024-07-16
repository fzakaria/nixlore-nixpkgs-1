From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Tue, 16 Jul 2024 02:48:22 +0000
Message-ID: <293135.c2229897744@nixpkgs.nixlore.dev>
In-Reply-To: <293135@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#issuecomment-2229897744
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall Thank you for the review, and sorry for getting back to this after such long delay!

I went with the recommended `toPythonModule` route to expose this package as part of the `pythonPackages` attribute set. Now you should be able to use it through the `python3Packages.libzfs_core` attribute without any additional environment variables being set. I needed to add a patch to change the `cffi` binding's `dlopen` call to refer to the `zfs-user` derivation directly, as in contrast to other packages using `cffi`, this one won't have the required shared libraries copied into the Python derivation itself.
