From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.discordpy: refactor
Date: Mon, 05 Aug 2024 13:57:20 +0000
Message-ID: <330347.rc1704164866@nixpkgs.nixlore.dev>
In-Reply-To: <330347.rc1693914373@nixpkgs.nixlore.dev>
References: <330347@nixpkgs.nixlore.dev> <330347.rc1693914373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330347#discussion_r1704164866
X-GitHub-Login: GetPsyched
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

The same should be done for `libopus`?

On a side note, I've asked upstream why they need `libopus` when `python3.opuslib` exists.
