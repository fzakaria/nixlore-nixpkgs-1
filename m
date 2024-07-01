From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP x64 darwin default to sdk 11
Date: Mon, 01 Jul 2024 20:52:43 +0000
Message-ID: <323679.c2201004263@nixpkgs.nixlore.dev>
In-Reply-To: <323679@nixpkgs.nixlore.dev>
References: <323679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323679#issuecomment-2201004263
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I support aligning `x86_64-darwin` and `aarch64-darwin` here, but don’t think we should do it until `@reckenrode’s` SDK rework happens.

ok. i built stdenv then tried inkscape but that dies on rustc https://github.com/NixOS/nixpkgs/issues/318674. I don't think that the SDK rework and this change are mutually exclusive -- or at least i do not think the sdk rework has started.  keeping x64 darwin at 10.12 should be possible with this change by leaving ` darwinSdkVersion = final.sdkVer or (if final.isAarch64 then "11.0" else "10.12");` in `lib/systems/default.nix`.
