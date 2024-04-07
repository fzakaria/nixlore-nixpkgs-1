From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Sun, 07 Apr 2024 22:43:47 +0000
Message-ID: <302147.c2041632490@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2041632490
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so this worked in a devShell but because I had https://github.com/NixOS/nixpkgs/pull/300905 in my local fork so we need to wait for that to reach master.
Getting it to work in sandbox was tricker than I thought because disabling patchShebang (which removes the `nvim` call and breaks nlua)  leaves /usr/bin/env untouched which is not available in sandbox. 
So I decided to hardcode the nlua shebang instead, which should work once https://github.com/NixOS/nixpkgs/pull/300905  is available.
