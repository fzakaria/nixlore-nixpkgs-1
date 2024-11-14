From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: update to new minor versions
Date: Thu, 14 Nov 2024 20:13:30 +0000
Message-ID: <355965.c2477322630@nixpkgs.nixlore.dev>
In-Reply-To: <355965@nixpkgs.nixlore.dev>
References: <355965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355965#issuecomment-2477322630
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note:

There is an ongoing discussion upstream about ABI incompatibilities for the new minor versions, which means that extensions compiled against e.g. 14.13 would potentially not work against 14.14. Of course - this doesn't affect us, because we rebuild all extensions anyway. There is discussion about fixing that by moving things in some structs around and essentially re-doing the release, though.

I am watching the discussion here: https://www.postgresql.org/message-id/flat/CABOikdNmVBC1LL6pY26dyxAS2f%2BgLZvTsNt%3D2XbcyG7WxXVBBQ%40mail.gmail.com

I think the best course of action right now is to proceed with this as planned - and if upstream decides to do something, then update to whatever they do immediately as well. I don't think we should wait for them. Given the nature of nix, we are prepared for whatever they do - after all the releases are not broken for us at all.

Edit: Imho, the direction it took is that there is not going to be any change.
