From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `system.etc.overlay` doesn't create /etc/NIXOS file
Date: Sun, 15 Sep 2024 09:24:27 +0000
Message-ID: <341453.c2351489318@nixpkgs.nixlore.dev>
In-Reply-To: <341453@nixpkgs.nixlore.dev>
References: <341453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341453#issuecomment-2351489318
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if any out of tree uses exit

yes, and usually if /etc/NIXOS doesn't exist, it fallbacks to /etc/os-release, as shown in this test case:

https://github.com/NixOS/nixpkgs/blob/e1b4ce3b8166285fb1f982886e48ca0c74d4bd8f/nixos/tests/switch-test.nix#L658-L660

anyway, it's probably used outside of nixpkgs, in some custom scripts. shouldn't we keep compatibility?
