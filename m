From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.discordpy: refactor
Date: Wed, 07 Aug 2024 13:42:59 +0000
Message-ID: <330347.rc1707025731@nixpkgs.nixlore.dev>
In-Reply-To: <330347.rc1693914373@nixpkgs.nixlore.dev>
References: <330347@nixpkgs.nixlore.dev> <330347.rc1693914373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330347#discussion_r1707025731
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

Ah, since we're adding `ffmpeg` and `libopus` in the patch anyway, we don't really need them in `dependencies` _or_ `propagatedBuildInputs`, right?
