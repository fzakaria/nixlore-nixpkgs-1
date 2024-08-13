From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Tue, 13 Aug 2024 05:45:25 +0000
Message-ID: <334243.c2285383393@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2285383393
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to prefer the kext to DriverKit? Otherwise, the easiest thing to do is set the deployment target to 11.0 and use the 11.0 SDK, patching `build.rs` as necessary. Set the stdenv to `overrideSDK stdenv { darwinMinVersion = "11.0"; darwinSdkVersion = "11.0"; }`. (The latter will be getting easier soon, but that’s the way to do it for now.)

Edit: Oh, wait. This is Rust. You probably can’t use `overrideSDK` if it’s building non-Rust code. 😕
