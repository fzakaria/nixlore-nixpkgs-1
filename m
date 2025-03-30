From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: fix unixd config v2 support
Date: Sun, 30 Mar 2025 14:28:31 +0000
Message-ID: <391085.c2764588390@nixpkgs.nixlore.dev>
In-Reply-To: <391085@nixpkgs.nixlore.dev>
References: <391085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391085#issuecomment-2764588390
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw do you think it's a good idea to declare most of config as option ?

Only if it is necessary (e.g. you want to set a default value), otherwise we just duplicate information without adding any benefit

> Also idk if [it](https://github.com/samos667/nixpkgs/commit/89a4bae2f336e9c88940c64d398c31eaa432016d#diff-cfbafac7f69ef08195582e6ca44f31554e7fb962c3f7cfa5460a2f8fe6913f9aR754-R756)'s the way to add/enforce a value(`version = 2`) in the freeform config

It's fine to do it that way, but you shouldn't mkForce it. We want this to clash with any user-defined values so that the user notices that there is a conflict.
