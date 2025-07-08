From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.24.0 -> 1.25.0
Date: Tue, 08 Jul 2025 13:32:52 +0000
Message-ID: <423260.rc2192549588@nixpkgs.nixlore.dev>
In-Reply-To: <423260.rc2191578215@nixpkgs.nixlore.dev>
References: <423260@nixpkgs.nixlore.dev> <423260.rc2191578215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423260#discussion_r2192549588
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
> @@ -28,31 +28,12 @@ buildGoModule (finalAttrs: {
> [...]
> -      --replace-fail "time.NewTimer(30 " "time.NewTimer(120 " \
> -      --replace-fail "time.NewTimer(time.Second * 10)" "time.NewTimer(time.Second * 120)" \
> -  '';
> -
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/VictoriaMetrics/VictoriaMetrics/lib/buildinfo.Version=${finalAttrs.version}"

Please see the linked issue in my previous comment (https://github.com/NixOS/nixpkgs/pull/423260#issuecomment-3046570705), and this PR. https://github.com/VictoriaMetrics/VictoriaLogs/pull/419 and 
https://github.com/VictoriaMetrics/VictoriaLogs/commit/7db3660c78dbca70200d48e3f59f2974139e705b



On the force push, that I did in the morning you see that that was explicitly the value before (which is grabbed from the linked Makefile), but that was not correct, thus resulting in VL not being able to report it's version.


I don't see that we should merge a version with a broken version report, even tho it's wrongly published on 1.25.0 by upstream.

Tho if you strongly ask for that I can ofc force push again the ref with the broken version report
