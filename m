From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Sat, 24 May 2025 00:06:52 +0000
Message-ID: <410179.c2906063205@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2906063205
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This revert is wrong, and the previous behaviour is a bug that results in some very questionable override behaviour at almost every call site.

Making `lib.meta.availableOn stdenv.hostPlatform null` evaluate to `true` isn't just weird & surprising, but makes it so that what almost every caller _actually_ wants to do is:
`fooSupport ? libfoo != null && lib.meta.availableOn stdenv.hostPlatform libfoo`

while the intuitive caller code:
`fooSupport ? lib.meta.availableOn stdenv.hostPlatform libfoo`
results in `fooSupport` being `true` when `libfoo` is null (i.e. not available), & only false when indicated through some meta platform attribute.

This is weird, inconsistent & clearly not what almost any caller actually had in mind, possibly none apart from SDL3.

> Sorry about the rush to revert here after no feedback on your PR and weeks of it being merged, especially as you did put it up before the freeze; with the timing of the release and the unexpected post‐freeze breaking change that only surfaced in the past few days it wasn’t viable to wait to hear back from you. I do think that treating null as always available is the correct approach, but I’m happy to discuss the change again in depth if you wanted to re‐propose it for 25.11 – I just want to make sure 25.05 goes smoothly in this regard.

This whole rushed process is incredibly dissappointing & highly demotivational. I expect better.
