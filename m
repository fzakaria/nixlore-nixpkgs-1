From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vpn-sclice: Doesn't work on darwin without distutils
Date: Wed, 26 Feb 2025 17:32:24 +0000
Message-ID: <385323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385323
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [the propagatedBildInputs here](https://github.com/NixOS/nixpkgs/blob/0a270bfb13e4b4071b6452c7994ac36c8d356ad7/pkgs/tools/networking/vpn-slice/default.nix#L36) are wrong and need to add distutils explicitly from python 3.12 on as it was removed from the standard library. Alternatively, adding setuptools would also work as the package prefers that (but that was never in the standard library)

I would like to provide a patch if that helps, though I would need some guidance. For example, I haven't found out how to do such version checks in nix, or ensure that this gets build for different versions of python.

I see there is no maintainer on that package... so I guess I just go ahead with a pull request?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385323
