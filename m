From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.linuxPackages_testing
Date: Sat, 21 Jun 2025 20:44:55 +0000
Message-ID: <415981.c2993763692@nixpkgs.nixlore.dev>
In-Reply-To: <415981@nixpkgs.nixlore.dev>
References: <415981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415981#issuecomment-2993763692
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@qubitnano](https://github.com/qubitnano) do you mind sharing how you root caused what removed the modules, and why bcachefs required it? Was there any tool you used, or just in-depth kernel build knowledge?

Just git and grep 😄 

This broke in linuxPackages_testing, so a quick search between 6.15..6.16-rc1 lead to ceef731b0e22df80a13d67773ae9afd55a971f9e, which states there are no more in-kernel users. So grepping commits in fs/bcachefs lead to 4bf4b5046de0ef7f9dc50f3a9ef8a6dcda178a6d.
