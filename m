From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set default channel to auto
Date: Tue, 17 Sep 2024 18:22:48 +0000
Message-ID: <342573.c2356612809@nixpkgs.nixlore.dev>
In-Reply-To: <342573@nixpkgs.nixlore.dev>
References: <342573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342573#issuecomment-2356612809
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I partly agree, channel 7 is definitely not ideal because of the overlap. I kept it at 7 because that was what the previous module did.

Originally, I was reluctant to change the default to ACS, since the driver for the mt76 based stick I just bought last year doesn't support it and hostapd just fails channel selection without any indication that it is unsupported by the driver. So I assumed it could  be the same for other devices. And IIRC the mt76 is also not a super old chip.

I would prefer ACS to be the default, but depending on the driver it might be hard to relate the errors back to a wrong channel configuration especially for anyone who's not super familiar with hostapd. I thus think it would be better to remove the default entirely and put a note detailing this in the description of the channel option, so that everyone will be forced to think about it.
