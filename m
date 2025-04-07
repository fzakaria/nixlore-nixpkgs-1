From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: add withMDNS + withDNS-SD arguments
Date: Mon, 07 Apr 2025 17:29:25 +0000
Message-ID: <396637.r2747575052@nixpkgs.nixlore.dev>
In-Reply-To: <396637@nixpkgs.nixlore.dev>
References: <396637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396637#pullrequestreview-2747575052
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few logic and style issues here, simple to resolve.
- In my opinion, `withLibMdns` would be better named as `withMDNS`, as mDNS is typically capitalized, [as seen elsewhere in nixpkgs](https://github.com/NixOS/nixpkgs/blob/87d61f14a63c84002296c715c229df79ab8b0272/pkgs/servers/samba/4.x.nix#L48), and the inclusion of `Lib` does not make particular sense, at least to me personally.
- Line 55 has an error, using the variable `withRodio` instead of the correct `withLibMdns`, or better `withMDNS`.

Also, perhaps adding [withDNS-SD](https://github.com/librespot-org/librespot/blob/cb958a07f22494294ee856be57d5e248f9c4383c/discovery/src/lib.rs#L84C1-L87C22) (with-dns-sd) as an option as well would be a good idea for completeness, although that could be left to a different PR if we have to.
