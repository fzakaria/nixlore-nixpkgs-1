From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Fri, 07 Jun 2024 20:44:10 +0000
Message-ID: <316695.c2155518331@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2155518331
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but I'm not aware of any way of checking if the correct key for a filesystem is already loaded.
> 
> Do you think we could check the kernel keyring somehow? I'm _very_ inexperienced with the keyring. If not, this is a case where I honestly think we should fix it upstream and add the necessary flag / command to bcachefs.

We could, using keyctl, but I'm not sure the key description (~name), which is something like `bcachefs:bde20fb2-d752-4610-8147-83fb54a81146`, is a "public API". This is probably worth discussing with the bcachefs people as well; it would also be nice if `bcachefs unlock` could [optionally] be a no-op if the key is already loaded.

EDIT: I think a "check if it's already decrypted" would also fit in to the `bcachefs unlock` command quite well, given that we already have `bcachefs unlock -c`.
