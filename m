From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Fri, 01 Nov 2024 20:03:19 +0000
Message-ID: <351778.c2452511754@nixpkgs.nixlore.dev>
In-Reply-To: <351778@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#issuecomment-2452511754
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strangely I noticed tests started failing in accelerate-package, which depends on torch, after this change

Interesting, do you have logs for these failures?

> I'm wondering should I just create additional package called torchWithMps, in similar fashion than there now exists torchWithCuda and torchWithRocm. The MPS should then be explicitly disabled in basic torch package, as it gets automatically detected now that the change to use apple-sdk_13 as buildInput was made

Not the craziest idea ever, but I feel like it would be simpler to avoid adding another derivation flag and alias if at all possible
