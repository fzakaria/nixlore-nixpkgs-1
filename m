From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: init at 3.51.1
Date: Sun, 21 Apr 2024 13:46:08 +0000
Message-ID: <305308.rc1573757975@nixpkgs.nixlore.dev>
In-Reply-To: <305308.patch.3e72972a25dc@nixpkgs.nixlore.dev>
References: <305308@nixpkgs.nixlore.dev> <305308.patch.3e72972a25dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305308#discussion_r1573757975
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  preFixup = ''
> +    wrapProgram $out/bin/lms \
> +      --prefix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
> +    wrapProgram $out/bin/lms-metadata \
> +      --prefix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
> +    wrapProgram $out/bin/lms-recommendation \
> +      --prefix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath buildInputs}"
> +  '';

Here I'm adding all the `buildInputs` into the `lib.strings.makeLibraryPath`. It's creating a lot of `LD_LIBRARY_PATH` exports. I think only `libSM` and `libICE` need to be in the `LD_LIBRARY_PATH`.
Should I fix it?
