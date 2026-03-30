From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Mon, 30 Mar 2026 16:46:12 +0000
Message-ID: <409306.c4156518597@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-4156518597
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, the "because" in :
https://github.com/NixOS/nixpkgs/blob/7a71fd422935cf6ea2b302b6056bce67c4d55cc8/nixos/modules/config/i18n.nix#L100-L104
makes it partially misleading (and what mislead me to think that the mapping algorithm was the bottleneck), since while it is true that `LANGUAGE` values are more diverse and flexible then the other keys, the true reason it is ignored when computing the locales required to be installed is because it (at least mostly) doesn't depend on them
