From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsLinux: set crossSystem instead of localSystem
Date: Thu, 06 Jun 2024 16:29:43 +0000
Message-ID: <317651.rc1629844287@nixpkgs.nixlore.dev>
In-Reply-To: <317651.rc1629785823@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev> <317651.rc1629785823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651#discussion_r1629844287
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -249,7 +249,7 @@ let
>        if stdenv.hostPlatform.isLinux
>        then self
>        else nixpkgsFun {
> -        localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
> +        crossSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";

That sounds reasonable given the current state of cross-compilation of Nixpkgs (though I wouldn’t say it works well, rather it works for well-tested {local,cross}System pairs, but that doesn’t cover glibc → glibc static cross-build, NixOS built from macOS, and a lot of other cases).

I think we’ve had a similar discussion in https://github.com/NixOS/nix/pull/10291 about this use case. W.r.t. tests, these do not change the resulting package output. So it doesn’t really matter where the tests are run as long the closures are byte-for-byte identical and reproducible. That is, as long as we can test that a certain set of packages is identical independent of the `localSystem`, it doesn’t really matter which derivation runs the tests (assuming that at least one does). Sure, that requires content-addressed derivations to get this right, but then there are a lot of other places that should be fixed before that.

I understand your point, but I do want to improve the current state of affairs. I’ll open separate PR for package-specific commits I’ve pushed to this branch, without this particular change.
