From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Wed, 11 Sep 2024 12:04:59 +0000
Message-ID: <302681.c2343482896@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#issuecomment-2343482896
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `global` section must be always on top and after this change it can end up after shares declarations (if they have a name starting with uppercase letter) which breaks everything... It seems the `global` options are only applied for the shares after the `global` section, this might even be a security issue.
