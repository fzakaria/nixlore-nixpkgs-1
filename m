From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudnn: hash correction and 8.9.6.50 -> 8.9.7.29
Date: Mon, 11 Dec 2023 18:47:25 +0000
Message-ID: <273604.c1850681728@nixpkgs.nixlore.dev>
In-Reply-To: <273604@nixpkgs.nixlore.dev>
References: <273604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273604#issuecomment-1850681728
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `fq7IA5osMKsLx1jTA1iHZ2k972v0myJIWiwAvy4TbLN` had anything to do with bad copy-pasting btw. That's the same hash I saw in the git blames, so either we broke it much earlier, or nvidia really has swapped the blob. Otherwise, we really should avoid editing these files manually. Instead, we want a deterministic and idempotent update script that we can run pre-commit style, instead of reviews. If two users run the updater and get the exact same output, the hashes pass the review. We should also add this to the CI probably
