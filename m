From: "mentalblock" <mentalblock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui missing additional dependencies
Date: Tue, 03 Dec 2024 23:27:55 +0000
Message-ID: <361550.c2515798212@nixpkgs.nixlore.dev>
In-Reply-To: <361550@nixpkgs.nixlore.dev>
References: <361550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361550#issuecomment-2515798212
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to revert https://github.com/NixOS/nixpkgs/pull/361572. After investigating more closely, it seems like these dependencies actually need to be configured for the `unstructured` package (https://github.com/NixOS/nixpkgs/blob/55d15ad12a74eb7d4646254e13638ad0c4128776/pkgs/development/python-modules/unstructured/default.nix#L1).

Here is the dependency reference:
https://github.com/Unstructured-IO/unstructured/blob/0fb814db6188813df61fd3aeb1905a9dae21771c/requirements/base.txt#L97
https://github.com/Unstructured-IO/unstructured/blob/0fb814db6188813df61fd3aeb1905a9dae21771c/requirements/base.txt#L63

@happysalada
