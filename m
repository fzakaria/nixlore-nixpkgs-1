From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.discordpy: refactor
Date: Tue, 06 Aug 2024 17:46:16 +0000
Message-ID: <330347.rc1705908108@nixpkgs.nixlore.dev>
In-Reply-To: <330347.rc1693914373@nixpkgs.nixlore.dev>
References: <330347@nixpkgs.nixlore.dev> <330347.rc1693914373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330347#discussion_r1705908108
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
> @@ -6,62 +6,62 @@
> [...]
> -    '';
> +  patchPhase = lib.optionalString withVoice ''
> +    substituteInPlace "discord/opus.py" \
> +      --replace-fail "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +
> +    substituteInPlace "discord/player.py" \
> +      --replace-fail "executable: str = 'ffmpeg'" "executable: str = '${lib.getExe ffmpeg}'"
> +  '';

If you were to use the package via `lib.getExe python3Packages.discordpy`, then the propagated build inputs would not come into play, making wrapping or patching the only working choice, but this is a library and not a cli tool...
