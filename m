From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Wed, 29 Oct 2025 20:00:18 +0000
Message-ID: <411943.c3463645906@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3463645906
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That confirms the library is simply not found but I don't know why it didn't look in /lib immediately after the custom DCV location like the others. Can you check that the library was packaged into the chroot environment? That store path can be found with `nix-store --query --requisites $(realpath $(which workspacesclient))|fgrep fhsenv-rootfs`
