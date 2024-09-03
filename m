From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Tue, 03 Sep 2024 01:40:16 +0000
Message-ID: <338795.rc1741335175@nixpkgs.nixlore.dev>
In-Reply-To: <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1741335175
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -54,6 +54,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      This would allow:
> +      - Running Megapixels from a nix shell and have access to extra postprocessing scripts instead of having to install globally
> +      - Installing Megapixels for different users with different postprocessing scripts installed per user without requiring hacks like setting the `/org/postmarketos/megapixels/postprocessor` dconf setting manually
> +
> +      but I (@Luflosi) won't do that as:
> +      - I don't know how to do it
> +      - This is much simpler
> +      - In the settings menu of Megapixels the user can select a different postprocessing script. The path to the script is then stored in a dconf setting. If the path changes, for example because it is in the Nix store and a dependency of Megapixels or the postprocessor changes, Megapixels will try to use this now non-existing old path. This will cause Megapixels to not save any images that were taken until the user opens the settings again and selects a postprocessor again. Using a global path allows the setting to keep working.

Didn't realize this was happening but now that you mention it I think I've ran into this issue before
