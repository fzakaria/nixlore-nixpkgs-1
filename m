From: "oliverwiegers" <oliverwiegers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: Add extraSettings option
Date: Fri, 16 May 2025 14:23:42 +0000
Message-ID: <393096.c2886871069@nixpkgs.nixlore.dev>
In-Reply-To: <393096@nixpkgs.nixlore.dev>
References: <393096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393096#issuecomment-2886871069
X-GitHub-Login: oliverwiegers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kradalby thanks for the review.
The format change is enforced by the CI. Without it the CI fails. [This check](https://github.com/NixOS/nixpkgs/actions/runs/14085254299/job/39447536352?pr=393096#logs) to be specific.

Adding unnamed values to the `settings` option might work. What does not work is adding something to an existing sub option like `settings.dns` that fails.
Resulting in us being unable to specify the nameservers and other dns stuff. This will be the case with other defined sub options as well.
