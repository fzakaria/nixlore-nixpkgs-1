From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sun, 15 Sep 2024 14:53:20 +0000
Message-ID: <337953.rc1760063918@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1760063918
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip-emoji-mapping/package.nix b/pkgs/by-name/zu/zulip-emoji-mapping/package.nix

Since this is a library, it needs to be left in its former location, in `python-modules`.
This allows it to be handled by multiple versions of Python.
See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications-building-packages-and-applications

`matrix-zulip-bridge` is an application, so it should go to `by-names`, and `zulip-emoji-mapping` is a library, so it should go to `python-modules`.
