From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 24 Oct 2025 10:54:29 +0000
Message-ID: <422272.c3442496420@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3442496420
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with either (and derived types such as oneOf) it is possible to create recursive types.

It is perfectly possible to create recursive types without `either`.

In fact, most types in `pkgs/pkgs-lib/formats.nix` are recursive, they just don't have any sub-options and they override their type `description` with a fixed value, so it doesn't need any further handling.

> In case of those reursive types there is no formally correct way to stop / break on a certain point. Thats why we didn't implement `getSubOptions` historically i think.

As with other recursive types, it is down to whoever is declaring the recursive type or option to handle it correctly, either by overriding `getSubOptions` or setting `visible = "shallow"`.

I believe the only reason `getSubOptions` hasn't been added to `either` is because it is difficult to do so without breaking end-user code that assumes it doesn't need to handle recursion itself.
