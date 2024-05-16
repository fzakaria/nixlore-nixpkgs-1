From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFlutterApplication: add macos support
Date: Thu, 16 May 2024 06:10:54 +0000
Message-ID: <311848.c2114108536@nixpkgs.nixlore.dev>
In-Reply-To: <311848@nixpkgs.nixlore.dev>
References: <311848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311848#issuecomment-2114108536
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue I found: Flutter calls out to rsync, but with the provided options it will copy the source permissions. When the source is in the nix store it incorrectly copies the read-only bits to the destination.
https://github.com/flutter/flutter/blob/cae2079ad2af24105c650c00d262ce53b6401a21/packages/flutter_tools/lib/src/build_system/targets/macos.dart#L57
