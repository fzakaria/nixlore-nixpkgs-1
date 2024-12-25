From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: EVDI
Date: Wed, 25 Dec 2024 14:38:55 +0000
Message-ID: <365907.c2561914738@nixpkgs.nixlore.dev>
In-Reply-To: <365907@nixpkgs.nixlore.dev>
References: <365907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365907#issuecomment-2561914738
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My instructions were for how to replicate the error.

I found the cause was I was using the linuxPackages_latest pkg for a kernel.
Changed it back to the default and it built successfully.

I changed:
boot.kernelPackages = pkgs.linuxPackages_latest;
To:
boot.kernelPackages = pkgs.linuxPackages;
