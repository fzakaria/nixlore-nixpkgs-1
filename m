From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-optimus: blacklist "nvidia_uvm"
Date: Thu, 22 May 2025 16:51:59 +0000
Message-ID: <396074.c2901938298@nixpkgs.nixlore.dev>
In-Reply-To: <396074@nixpkgs.nixlore.dev>
References: <396074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396074#issuecomment-2901938298
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, at the time of sending this PR I was playing around with the `nvidiaOptimus.disable` option and the NVIDIA card was still being used so after an `lsmod`, I found out that `nvidia_uvm` was still in use (even `nvidia-smi` was responding as usual instead of erroring out). I was able to completely power the NVIDIA card down by adding `nvidia_uvm` to the blacklist!

don't worry i guessed it would need to be tested before merging so I had tried it on my Intel and NVIDIA laptop at the time of sending this PR :D
