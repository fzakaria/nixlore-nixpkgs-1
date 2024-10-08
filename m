From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 08 Oct 2024 18:22:17 +0000
Message-ID: <347222.rc1792320825@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1792263385@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1792263385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792320825
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,396 @@
> [...]
> +  # Set to `!privacySupport` or `false`.
> +  crashreporterSupport ?
> +    !privacySupport && !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isMusl,
> +  geolocationSupport ? !privacySupport,
> +  webrtcSupport ? !privacySupport,
> +}:
> +let
> +  surfer = buildNpmPackage {

We can but I don't see much of a reason to, at least not yet. It's only used by this package so far, and changes to `surfer` could require changes to `zen-browser` as well, since surfer is what does the building. I think keeping them together makes more sense for now, but that can be re-visited if any other Firefox forks decide to use it as well.
