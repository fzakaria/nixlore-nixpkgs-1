From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:40:08 +0000
Message-ID: <272380.c1858079149@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858079149
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, but I see no reason to vendor it.

@linsui The reason is so the file doesn't have to be generated. Generating it is much harder than just saving it. In this case, not saving it reduces *a lot* of convenience, as either maven-metadata would have to be generated in Nix for *each* dependency, or the snapshot/latest.integration pins would have to be brought back to derivations' code, which is bad.

> I saw lots of waiting for lock message when downloading the deps. Can they be avoided?
>
> Does the mitm-cache fetcher works with (mitm-)proxy? It seems that's not considered.

The deps fetcher simply uses `fetchurl` (for downloading files) and `writeFile` (for maven-metadata) and merges it using `runCommand`. It doesn't use mitm-cache in any way. mitm-cache is only used for generating deps.json, and for feeding the *fetched* deps to Gradle.
