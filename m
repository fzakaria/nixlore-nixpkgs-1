From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Fri, 16 May 2025 12:43:34 +0000
Message-ID: <404323.c2886617887@nixpkgs.nixlore.dev>
In-Reply-To: <404323@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#issuecomment-2886617887
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this verification needs to be done at package level, for any packages that ship udev rules. so failures can be caught early.

otherwise we will see packages building fine, but when someone tries to use it, it blows up in `udev-rules`.
