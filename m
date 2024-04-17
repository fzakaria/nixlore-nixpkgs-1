From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Wed, 17 Apr 2024 08:14:08 +0000
Message-ID: <298479.c2060669577@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2060669577
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy with that proposal, yup!

To be sure I understand the proposal, another way to say it is:

1. We try to keep the latest version of k3s up to date on unstable
2. We try to backport new versions of k3s to the stable release
3. If the newest version on the stable release is different from unstable, we also keep that "latest stable version" on unstable.

This leads to unstable having either 1 or 2 k3s versions, and stable having all versions between the version on unstable when it was cut, up to the current version on unstable, or one version before.

Specifically, that might lead to things like (using hypothetical future versions) "Stable has 1.28 (version when it was cut) + 1.29 + 1.30, unstable has just 1.30, or unstable has 1.30 + 1.31".

Does that sound accurate?

If I'm summarizing what you're saying correctly, that sounds good to me!
