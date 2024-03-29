From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable debug-shell.service.
Date: Fri, 29 Mar 2024 19:19:17 +0000
Message-ID: <299717.c2027648521@nixpkgs.nixlore.dev>
In-Reply-To: <299717@nixpkgs.nixlore.dev>
References: <299717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299717#issuecomment-2027648521
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be noted that the switch to `bashInteractive` is a very pleasant switch, but it costs 350K in initrd size. We've been slowly inflating the initrd size for systemd stage 1, and it's up to 17M now, so this isn't exactly welcome. But I personally think it's worth it, and we're still competitive with other distros' initrd sizes. e.g. The one in the fedora 38 vagrant image is 29M.
