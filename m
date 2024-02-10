From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added postgres user password option
Date: Sat, 10 Feb 2024 13:51:38 +0000
Message-ID: <274837.c1937012335@nixpkgs.nixlore.dev>
In-Reply-To: <274837@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837#issuecomment-1937012335
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any alternative suggestions to provide passwords for postgres accounts?

You can use `preStart` of your service or spawn an ad-hoc systemd unit (oneshot, whatever you want) to provide passwords for Postgres accounts, there's _no_ need to put it _inside_ the PostgreSQL NixOS module.

In the future, when I have time, I will try to document and explain how people can build a set of ensure options for what they like _out of tree_.
