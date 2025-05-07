From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Wed, 07 May 2025 20:37:55 +0000
Message-ID: <375376.c2860280365@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2860280365
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, as far as NixOS is concerned, we should set `reloadIfChanged = true` on our network daemons. Taking down networking for stc is *very bad*.

As for the systemd stuff, I think you'll have a hard time convincing upstream that anything other than pathological behavior is expected when networking is taken down under an NFS mount.

If you want to apply that systemd patch, just set `systemd.package = pkgs.systemd.overrideAttrs ...` rather than using `replaceDependencies. The `replaceDependencies` mechanism is a big hammer that's extremely hacky and plenty of drawbacks. Completely unnecessary in this scenario.
