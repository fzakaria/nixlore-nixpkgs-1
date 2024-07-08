From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Mon, 08 Jul 2024 16:51:22 +0000
Message-ID: <313671.c2214683476@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2214683476
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Still having some trouble with the tests to add the rules before suricata starts... Need to look into this, `ids.copy_from_host` can't be used, because the service is being started on machine startup and crashes directly, which causes the test to fail...~~

EDIT: I forgot that [tmpfiles](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html) is able to create a file with content, which solves this problem

For some reason I am not able to override the default network configuration of the nodes. I've tried disabling dhcp and setting static addresses, but that doesn't work. For now I have a test that uses dhcp, but I think it is not ideal. What do you think about this problem?
