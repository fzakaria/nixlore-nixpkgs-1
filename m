From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs: add vpl-gpu-rt
Date: Thu, 13 Jun 2024 01:08:27 +0000
Message-ID: <319429.c2164166763@nixpkgs.nixlore.dev>
In-Reply-To: <319429@nixpkgs.nixlore.dev>
References: <319429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319429#issuecomment-2164166763
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't add `vpl-gpu-rt` to the inputs of *any* package. It's only used as one of the backing implementations of `libvpl`. If your hardware needs `vpl-gpu-rt` for QSV you should add it to `hardware.opengl.extraPackages`. `obs` should then be able to use it through `libvpl`.
