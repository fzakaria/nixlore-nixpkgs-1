From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: Use keyctl over ramfs
Date: Fri, 29 Dec 2023 23:40:03 +0000
Message-ID: <273591.c1872391873@nixpkgs.nixlore.dev>
In-Reply-To: <273591@nixpkgs.nixlore.dev>
References: <273591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273591#issuecomment-1872391873
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stackcoder It's likely we'll have to deprecate the old yubikey and gpg things along with scripted stage 1. They're *very obscure* in terms of implementation anyway. systemd-initrd makes it very easy to use FIDO2 though, so I hope we have most users covered that way.

Anyway, yes, systemd-initrd does already use the kernel keyring for exactly this purpose.
