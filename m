From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 08 Oct 2024 17:34:50 +0000
Message-ID: <347222.rc1792263385@nixpkgs.nixlore.dev>
In-Reply-To: <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792263385
X-GitHub-Login: Titaniumtown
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

Should this be split off into a separate package? There's nothing else using surfer (for now), so it may be fine for now.
