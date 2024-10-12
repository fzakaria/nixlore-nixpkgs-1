From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sat, 12 Oct 2024 15:34:10 +0000
Message-ID: <344925.c2408603311@nixpkgs.nixlore.dev>
In-Reply-To: <344925@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2408603311
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I'm actually wondering if we should do some `passthru.sandboxAdjustments` to each extension (although it's a little weird how a package exposes a partial module here). These could be `mkMerge`d together. Bottom line is that each existing extension gets checked.

cc extension maintainers @1000101 @bbigras @chayleaf @danbst @DeeUnderscore @DerTim1 @diogotcorreia @esclear @euank @gaelreyrol @ggPeti @idontgetoutmuch @ivan @jopejoe1 @k0001 @MarcWeber @mmusnjak @netcrns @nialov @qoelet @shivaraj-bh @sikmir @spinus @steve-chavez @takeda @thenonameguy @typetetris @willcohen @WilliButz @wolfgangwalther @zimbatm @sikmir @imincik would be helpful if you could check which of your extensions will have compatibility problems.

I don't think we can do much for stuff that isn't packaged in nixpkgs though except for good release notes.
