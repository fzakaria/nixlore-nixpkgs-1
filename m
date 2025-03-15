From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Sat, 15 Mar 2025 08:50:28 +0000
Message-ID: <361461.r2687523912@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#pullrequestreview-2687523912
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In addition to my comment about the keyring, I am not so sure I like the idea of including bcachefs in the ISO by default in the first place. It is still considered an experimental file system in the kernel. The logic in the `tasks/filesystems/bcachefs.nix` module is not relevant to the ISO, and `bcachefs-tools` can be easily acquired with `nix-shell -p bcachefs-tools`. Although I think bcachefs has a very bright future ahead of it, I do not like the idea of us effectively endorsing the use of an experimental file system in the official ISO by including its tools, especially when they're so easy to get manually.

I'm willing to be overruled on this, but that's my take on it.
