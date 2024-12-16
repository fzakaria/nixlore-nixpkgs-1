From: "jeholliday" <jeholliday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux Hardened Kernel Updates 2024-12-14
Date: Mon, 16 Dec 2024 05:03:14 +0000
Message-ID: <365214.c2544603867@nixpkgs.nixlore.dev>
In-Reply-To: <365214@nixpkgs.nixlore.dev>
References: <365214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365214#issuecomment-2544603867
X-GitHub-Login: jeholliday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried running these changes on v6.12, and I haven't had any issues with it running.

I am however confused by all of the changes to the kernel config. I see the comment `Use a lower priority to allow these options to be overridden in hardened/config.nix`, but as far as I can tell you're just setting the same the value in both places. If that is the case, would it not be better to not make unnecessary changes?

It seems like maybe the two Rust related config options might actually cause problems to be configured for the hardened profile unconditionally because they are only conditionally defined in the common config.
