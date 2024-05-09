From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add an option to ignore warnings
Date: Thu, 09 May 2024 09:41:59 +0000
Message-ID: <310199.c2102317346@nixpkgs.nixlore.dev>
In-Reply-To: <310199@nixpkgs.nixlore.dev>
References: <310199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310199#issuecomment-2102317346
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might be easier to configure SuccessExitStatus= for the systemd service instead.

that would only work if the service consisted only of one borg invocation. With set -e, if borg create returns a warning and we exit, borg prune/compact are not run.
