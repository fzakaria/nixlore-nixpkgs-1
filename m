From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_rpi4.kernel for zfs or any kernel with overrides
Date: Sun, 26 Jan 2025 21:22:25 +0000
Message-ID: <376820.c2614596424@nixpkgs.nixlore.dev>
In-Reply-To: <376820@nixpkgs.nixlore.dev>
References: <376820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376820#issuecomment-2614596424
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, commit c805021f3a95da44a1811f1235b997f57d893dc3 broke overriding kernel attrs in general, i think because it referenced `finalKernel` in `moduleMakeFlags` which will always be pre-override?

(i think in general its impossible to ref to drv outputs from within the drv? that's why `$out`, etc. are used. is my understanding correct?)
