From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutterPackages-source.*.engine`: no `/out/host_*/gen/` in engine output?
Date: Mon, 25 Nov 2024 15:37:10 +0000
Message-ID: <358937.c2498354424@nixpkgs.nixlore.dev>
In-Reply-To: <358937@nixpkgs.nixlore.dev>
References: <358937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358937#issuecomment-2498354424
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to run `flutter --local-engine=host_debug_unopt --local-engine-host=host_debug_unopt build bundle` with `--debug`.

`--debug` is the default mode. the error persists when explicitly passing it, because the flutter command follows the exact same codepath. from what I can tell, whether the app is in release or debug mode is the only thing that matters (indeed, the missing file is never referenced when not in debug mode), and both of these are allowed to build against either release or debug engine. there is probably some subtle dependency, which is why my actual build does make sure they're always aligned. but I simplified it for this issue, because it seems to not matter.
