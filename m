From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] runInLinuxVM: refactor structuredAttrs support, fix disko
Date: Sat, 30 Nov 2024 16:21:14 +0000
Message-ID: <360413.c2509023165@nixpkgs.nixlore.dev>
In-Reply-To: <360413@nixpkgs.nixlore.dev>
References: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413#issuecomment-2509023165
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for disko, this line is the problem:

https://github.com/nix-community/disko/blob/b71e3faca99b40fb801f03fd950fbefbbba691a4/lib/make-disk-image.nix#L204C7-L204C62

This *clears* all other env-vars, that we had saved previously - including `$stdenv`.

Maybe make `>` a `>>` here, so that you only override `origBuilder`?
