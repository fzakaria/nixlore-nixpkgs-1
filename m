From: "systemofapwne" <systemofapwne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: fix for python module failing to install
Date: Fri, 26 Apr 2024 10:40:17 +0000
Message-ID: <306273.c2079136120@nixpkgs.nixlore.dev>
In-Reply-To: <306273@nixpkgs.nixlore.dev>
References: <306273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306273#issuecomment-2079136120
X-GitHub-Login: systemofapwne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @systemofapwne ! Thanks for debugging this issue, and attempting to solve it. Also, welcome to Nixpkgs.
> 
> > It rewrites upstreams derived installation path for the python module (`/nix/store/-uhd/../-python-3.XY-env/lib/python-3.XY/site-packages` -> `/nix/store/-uhd/lib/python-3.XY/site-packages`) to avoid permission problems.
> 
> I read upstream's CMake files to get some context for your patch, and I think that now, since we have a better understanding of how they work, we can suggest to them a fix that will be acceptable by them as well.
> 
> My main comment is below. In general, I dislike using such patches, as they are easy to become inapplicable when versions are bumped. I also read upstream's source code for their `master` branch, vs the `v4.6.0.0` tag, and I'm afraid your patch will become a maintenance burden on the next uhd release, or the releases afterwards.
> 
> Additionally, I think that if this `enablePythonApi` feature will be properly fixed, we can set it to `true` by default, so that we will be forced to test that it works on every release of `uhd`.

I have absolutely the same view on this as you, since I noticed the same change between master and the uhd-4.6 branch. A change of upstream is most welcome. E.g. by allowing an override for the VENV detection by a build parameter.

To the regexp: I think this mostly became necessary due to this packages structure of handling the python env: https://github.com/NixOS/nixpkgs/blob/ac83fcb6eea91e193d73bc1ea57cd3c85f34fa8c/pkgs/applications/radio/uhd/default.nix#L44 . For UHD 3.5, this regexp was not necessary (https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/radio/uhd/3.5.nix).

Little sidenote: UHD 3.5 (nixpkgs 21.11) was properly installing the uhd python bindungs due to the VENV check failing upstream and the python-env of this package being differently defined. That together lead to my patch.
