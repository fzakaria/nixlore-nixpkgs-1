From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/amazon-init: userData script depends on multi-user.target but is also wanted by multi-user.target
Date: Tue, 13 May 2025 11:42:17 +0000
Message-ID: <406738.c2876169858@nixpkgs.nixlore.dev>
In-Reply-To: <406738@nixpkgs.nixlore.dev>
References: <406738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406738#issuecomment-2876169858
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising the issue.  The problem IIRC is that without this `nixos-rebuild switch` hangs forever because it doesn't support getting run until `multi-user.target` has finished. It's a bit of a mess.

I would advise not ordering anything after `amazon-init.service`. Instead rely on the `nixos-rebuild switch` starting up your service during the switch.
