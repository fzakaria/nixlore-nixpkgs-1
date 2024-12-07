From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sat, 07 Dec 2024 08:52:02 +0000
Message-ID: <362481.c2525035677@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#issuecomment-2525035677
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to have an assertion, you should undo the type merging error (because type merging happens before assertions). You can assign the device from the label option using `mkDefault` for instance.

And then in the assertion you can check whether the label is set (e.g. using the `options` module argument), and if so if the device is set to `/dev/disk/label/<...>`, and if not trigger the assertion.
