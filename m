From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winegui: init at 2.4.2
Date: Mon, 26 Feb 2024 21:49:32 +0000
Message-ID: <291649.c1965355527@nixpkgs.nixlore.dev>
In-Reply-To: <291649@nixpkgs.nixlore.dev>
References: <291649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291649#issuecomment-1965355527
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting rid of `ccache` and adding 
    ```
    cabextract
    wine
    wget
    unzip
    p7zip
    ```
and commenting out the `buildPhase` lets it build. It can't find winetricks or wine binary, though - I think an implementation similar to bottles is needed: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/misc/bottles/fhsenv.nix

If you think ccache is worth it I think the way to do it is to use `ccacheStdenv`, but I think it's a little more complicated than just replacing `stdenv` https://nixos.wiki/wiki/CCache
