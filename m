From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 10:28:40 +0000
Message-ID: <354535.c2495924477@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495924477
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the `rm "$out"` line fails.

Grepping for `rm "$out"` didn't lead me anywhere until I realized that I needed to be looking for `rmdir "$out"` instead.

> It's a good change, as most people would rm $out when using runInLinuxVM, but we must address the backward incompatibility.

I can only find two uses of `runInLinuxVM` in nixpkgs. Your's is easily fixed by removing the rmdir. Still have to understand how it's used for docker.

Is it used more often outside of nixpkgs?
