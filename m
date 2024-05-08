From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Collabora
Date: Wed, 08 May 2024 12:27:23 +0000
Message-ID: <308151.c2100465195@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151#issuecomment-2100465195
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The actual issue I came across is that collabora expects to run an each tab/window process in a chroot environment and I couldn't get past that

This was a problem I ran up against as well. Unfortunately, I think we shouldn't try to disable this, Collabora Online expects this for security reasons. The approach I was trying before was to make a NixOS module with some security wrappers to give COOL the capabilities it wants. I think I got into some trouble with trying to force COOL to use a wrapped coolmount binary around this point and never got it working, but it was definitely the most promising approach I have seen...

> because I didn't want to just package it without the nixos module

...and yes, so I think if you did package it without the module you would end up finding it still very challenging to make it run. The module is definitely a good approach.
