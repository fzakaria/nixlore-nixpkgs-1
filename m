From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: Fix emergencyAccess to work with `null`.
Date: Fri, 16 Aug 2024 07:21:31 +0000
Message-ID: <334337.c2292970356@nixpkgs.nixlore.dev>
In-Reply-To: <334337@nixpkgs.nixlore.dev>
References: <334337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334337#issuecomment-2292970356
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly think 30c36b47062f5cab53da07d9ed4ff1bd2b98ce36 should not have carried over the `nullOr` part of the type, but `emergencyAccess` should instead be `types.oneof [ bool (passwdEntry str) ]`.

It's the user who can explicitly set this to another value, and I'd rather have the user do the checking of `config.users.users.<user>.hashedPassword` to not be null before copying over that same value.

@klemensn, thoughts?
