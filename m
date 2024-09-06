From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 13:28:45 +0000
Message-ID: <340059.r2286275809@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#pullrequestreview-2286275809
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hard no from me.

I am not willing to help maintain niche external use-cases that built on top of an internal abstraction.
I've been there before, it's painful.
There are no stable guarantees for that internal generic.nix file and I would like to keep it that way.

The actual Forgejo derivation isn't all that long, so I'd recommend copying it to your local config instead, if you that's easier for you.

I can assure you, what you are trying to accomplish is already possible with `overrideAttrs`, it's just very hacky.
Most notably, you could replace that `cp -R ./{templates,options} ${frontend}/public $data` line in `postInstall` to point to your own frontend derivation output.
