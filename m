From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTests.installer.simpleUefiSystemdBoot` fails on darwin
Date: Mon, 19 May 2025 07:50:02 +0000
Message-ID: <408618.c2889982685@nixpkgs.nixlore.dev>
In-Reply-To: <408618@nixpkgs.nixlore.dev>
References: <408618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408618#issuecomment-2889982685
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what is or isn't substituted. That could be part of what happened, or it could be that a remote builder did a fallback build or had a negative cache entry. Basically whenever you have multiple stores interacting in a build, you have opportunities for frankenbuilds.

As for this error, all I really know is that others have shown this kind of thing to happen with `closureInfo` in situations they've had.

The Nixpkgs version only affects what `.drv`s are generated. The frankenbuild hypothesis is only about the effects of an impurity that is caused by a derivation, not an impurity caused by evaluation, resulting in distinct `.drv`s. The latter would tend to cause distinct builds as the input-addressed output hashes are different. Although that doesn't preclude the additional existence of build level impurities, it would not be the cause of this particular error.
