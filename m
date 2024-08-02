From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Fri, 02 Aug 2024 18:32:01 +0000
Message-ID: <313995.rc1702188971@nixpkgs.nixlore.dev>
In-Reply-To: <313995.rc1702179866@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.rc1702179866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1702188971
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # pythonImportsCheck = [ "soundcard" ];
> +
> +  passthru.tests.vm-with-soundcard = testers.runNixOSTest ./test.nix;
> +
> +  meta = with lib; {
> +    description = "A Pure-Python Real-Time Audio Library";
> +    homepage = "https://github.com/bastibe/SoundCard";
> +    changelog = "https://soundcard.readthedocs.io/en/latest/#changelog";

It might be better to change it to
`"https://github.com/bastibe/SoundCard/blob/${version}/README.rst#changelog"`
since we can use the current version this way.
