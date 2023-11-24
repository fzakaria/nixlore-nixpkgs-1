From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bat
Date: Fri, 24 Nov 2023 14:50:10 +0000
Message-ID: <269631.c1825778346@nixpkgs.nixlore.dev>
In-Reply-To: <269631@nixpkgs.nixlore.dev>
References: <269631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269631#issuecomment-1825778346
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tested this on a ZFS machine and I couldn't reproduce it, so yet again apples annoying filesystem strikes us.

You have to create the dataset with the `utf8only` (or alternatively `normalization`) property enabled. This is not the default, however the official ZFS docs recommend this setting. Also you might need to have `/tmp` be in the same dataset instead of a `tmpfs`.

> Please create a PR to skip this on darwin and check if that fixes your issue.

I am on NixOS, not Darwin, but one of the issues I linked claims that Darwin users are also sometimes affected by this problem (no relation to ZFS in that case).

Ideally, we should disable this test for everyone since the choice of the filesystem is orthogonal to whether it's Darwin or NixOS or whatever.

Sorry, if my original description wasn't clear.
