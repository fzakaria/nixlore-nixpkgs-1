From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/libinput: Allow 'custom' acceleration profile
Date: Sun, 12 May 2024 09:47:05 +0000
Message-ID: <310631.c2106187893@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631#issuecomment-2106187893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, but is there any way for the user to define what the acceleration function _actually_ is in Nix?

This can be done with `services.xserver.libinput.(mouse/touchpad).additionalOptions` by using the relevan libinput options like `Option "AccelStepMotion"` and `Option "AccelPointsMotion"`. The problem was that the `AccelProfile` enum is forced to *always* have a value, which couldn't be overridden via `additionalOptions`. So you could define an acceleration function, but couldn't set libinput to use the `custom` profile.
