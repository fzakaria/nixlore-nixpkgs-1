From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.discordpy: refactor
Date: Mon, 05 Aug 2024 07:28:45 +0000
Message-ID: <330347.rc1703663044@nixpkgs.nixlore.dev>
In-Reply-To: <330347.rc1693914373@nixpkgs.nixlore.dev>
References: <330347@nixpkgs.nixlore.dev> <330347.rc1693914373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330347#discussion_r1703663044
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

So, as long as we have `ffmpeg` as a runtime dependency, we don't need to do this substitution, right?
