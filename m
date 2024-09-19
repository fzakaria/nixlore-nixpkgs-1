From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symmetrica: compile with -std=c99
Date: Thu, 19 Sep 2024 12:26:47 +0000
Message-ID: <342275.c2360851692@nixpkgs.nixlore.dev>
In-Reply-To: <342275@nixpkgs.nixlore.dev>
References: <342275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342275#issuecomment-2360851692
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I think the `-Wno-unsequenced` suggestion is a good one, but I still have hope that upstream will fix the corresponding undefined behaviour (there's an open Merge Request) so I will wait to see if it is required by Hydra. I feel more comfortable disabling `-Wdeprecated-non-prototype` because the generated warning essentially means "this will break with C23", which we can sidestep by never compiling in C23 mode in the first place.
