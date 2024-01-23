From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jupyter related packages updates 2024-01-20
Date: Tue, 23 Jan 2024 13:54:36 +0000
Message-ID: <282199.c1906109170@nixpkgs.nixlore.dev>
In-Reply-To: <282199@nixpkgs.nixlore.dev>
References: <282199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282199#issuecomment-1906109170
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking.
There are too many false failures this time due to the previous python-updates.
I suggest looking at the logs or using hydra-check.

> BTW, we now know from https://github.com/NixOS/nixpkgs/issues/280539 that patch version updates can cause regressions in obscure parts of Jupyter that affect users. I'm not sure what we can do about this, since it seems to arise from the Jupyter team being insufficiently careful about semver constraints. I guess we could bump Jupyter stuff less frequently and/or apply some manual testing each time, as painful as that would be.

The jupyter package sometimes has security-related updates, as mentioned in the comments above.
So I don't want to update less often.
Also, regarding the version mismatch, I think we can prevent it to some extent by batch updates.
Until now, jupyter-related packages have been updated occasionally by r-ryantm or someone else.
This caused some packages to be older than expected upstream.

Also, before submitting this PR, I confirmed that the reported problem is not reproducible.
Now we only have to pay attention once a week, otherwise we would have to check packages several times a week, as the number of commits included in this PR indicates.
