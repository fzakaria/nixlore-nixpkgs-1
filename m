From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-vault exec runs `bash` instead of `bashInteractive`
Date: Thu, 15 Aug 2024 10:22:25 +0000
Message-ID: <334665.c2291030649@nixpkgs.nixlore.dev>
In-Reply-To: <334665@nixpkgs.nixlore.dev>
References: <334665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334665#issuecomment-2291030649
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work if you `export PATH=${bashInteractive}/bin:$PATH` before calling patchSehbangs.

The issue is that by default, the PATH comprises all the inputs, lexicographically ordered by their store path. AKA sorted by the hashes.
