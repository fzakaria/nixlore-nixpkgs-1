From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Thu, 07 Nov 2024 15:18:36 +0000
Message-ID: <351778.rc1832864500@nixpkgs.nixlore.dev>
In-Reply-To: <351778.rc1831825490@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev> <351778.rc1831825490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#discussion_r1832864500
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

I can add USE_MPS = stdenv.hostPlatform.isDarwin; however it is slightly redundant since MPS gets enabled anyway if it is found. And if it's not found, then there's not any error about that. Of course, the pytorch project itself might change if they want to enable MPS or not by default, and for that the explicit flag could be better.
