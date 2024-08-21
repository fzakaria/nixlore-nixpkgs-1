From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Wed, 21 Aug 2024 14:25:41 +0000
Message-ID: <328472.rc1725152265@nixpkgs.nixlore.dev>
In-Reply-To: <328472.rc1721020391@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.rc1721020391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1725152265
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix

That should work indeed! "Just" need to pass in the correct generator function.

I must say though that the reason I started hacking on this feature is actually because I did _not_ want to let the secret files have any structure. Because that means the final user must get the structure right and there's no easy way to give a meaningful error message. The experience for getting the structure right can be frustrating as I experienced first hand.
So I started on this because I wanted the structure of the config file to be determined in Nix directly, and any secret files would then only contain the secret value itself.
