From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Thu, 15 Aug 2024 21:42:21 +0000
Message-ID: <322400.c2292316112@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2292316112
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bit unfortunate this changed mid `24.05`. Isn't this supposed to be a stable release?

this was due to security vulnerability in docker v24

if you switch to `hardware.nvidia-container-toolkit.enable` docker nvidia will work again, just need to use new args to pass GPU
eg 
` --device=nvidia.com/gpu=0`
