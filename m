From: "squell" <squell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --sudo --ask-sudo-password fails with sudo-rs
Date: Mon, 06 Jan 2025 16:29:00 +0000
Message-ID: <371156.c2573464017@nixpkgs.nixlore.dev>
In-Reply-To: <371156@nixpkgs.nixlore.dev>
References: <371156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371156#issuecomment-2573464017
X-GitHub-Login: squell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the reason that `nixos-rebuild-ng` needs to disable the password prompt? (I.e., if we simply accept `--prompt=` in sudo-rs but ignore it, will that fix this problem?)

The reason we are hesitant with this feature in general is, as @thiagokokada points out, that it's kludgy to implement (there might be other authentication modules than passwords, and a PAM module may be more chatty so `--prompt=` doesn't completely silence all PAM prompts anyway, e.g. `pam_pkcs11` will send messages like "Smartcard authentication starting" that are not part of the prompt). And the benefits of this feature did not seem compelling to us a year ago while we do see a (small) potential for abuse. 

Note that with original sudo, modifying the sudo prompt doesn't require any particular privileges.
