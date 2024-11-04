From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Set /var/lib/acme permissions to 755
Date: Mon, 04 Nov 2024 15:35:40 +0000
Message-ID: <353659.c2455033576@nixpkgs.nixlore.dev>
In-Reply-To: <353659@nixpkgs.nixlore.dev>
References: <353659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353659#issuecomment-2455033576
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setting of [StateDirectoryMode here](https://github.com/NixOS/nixpkgs/blob/a86d06940e17a4c236d9ea3cefdd323cad362679/nixos/modules/security/acme/default.nix#L156) should have been doing this already. I'm not sure how it is getting into that state, perhaps it's[ these tmpfiles rules?](https://github.com/NixOS/nixpkgs/blob/a86d06940e17a4c236d9ea3cefdd323cad362679/nixos/modules/security/acme/default.nix#L979)

How were you able to validate that this fixes the permissions? I would assume homeMode is a one time operation when the directory is created.
