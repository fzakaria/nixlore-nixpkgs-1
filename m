From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: implement --transfer-mode flag
Date: Tue, 20 May 2025 21:19:28 +0000
Message-ID: <404789.c2895860283@nixpkgs.nixlore.dev>
In-Reply-To: <404789@nixpkgs.nixlore.dev>
References: <404789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404789#issuecomment-2895860283
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the idea of the bastion host deploy scenario is deploying to hosts that are not directly accessible from the local machine. So I'd expect the switch to succeed when this is the case. So instead of `ssh root@target -- nix-env ...`, for `transfer-mode=bastion` the command would be something like `ssh -A root@builder -- ssh root@target -- nix-env ...`. As far as I can tell, `nixos-rebuild` indeed does not support this usecase.
