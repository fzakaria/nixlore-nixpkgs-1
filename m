From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 22:00:44 +0000
Message-ID: <372216.c2581324509@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581324509
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Unable to open '/etc/dconf/db/nix/store/h2ry75cvpm3alp485lcis72j58vrw8wb-dconf-db', specified in dconf profile`

This error message has not seemed to exist in dconf since version 0.13.0, released over 12.5 years ago at this point, and somewhat before `file-db` was even implemented

I checked Steam to see, and sure enough the runtime package downloaded from Valve has a GIO GSettings module for dconf based on version 0.12.0, which is likely to cause problems in any modern distros (Using `file-db` is not a NixOS exclusive, though it's possible Ubuntu and SteamOS avoid using anything other than `user-db` and `system-db` in provided default profiles)
