From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Mon, 01 Apr 2024 08:28:24 +0000
Message-ID: <288895.rc1546104586@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1546017153@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1546017153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1546104586
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "rainbowcrack";
> +  version = "1.8-0kali1";
> +
> +  src = fetchFromGitLab {
> +    group = "kalilinux";

maybe i am getting it wrong but when version 1.7 is used { lib
, stdenvNoCC
, fetchurl
, alglib
, unzip
}:

stdenvNoCC.mkDerivation rec {
  pname = "rainbowcrack";
  version = "1.7";

  src = fetchurl {
    url = "http://project-rainbowcrack.com/rainbowcrack-1.7-linux64.zip";
    hash = "sha256-iSaLYayVZpUyWEWjvim/psyJ3lrmKDNPWLe1gD5pE1M=";
  };

  buildInputs = [ alglib unzip ];

  installPhase = ''
    mkdir -p $out/{bin,share/rainbowcrack}
    cp *.txt $out/share/rainbowcrack
    cp -R rt* rcrack $out/bin
    chmod +x $out/bin/*
  '';

  meta = with lib; {
    description = "Rainbow table generator used for password cracking";
    homepage = "http://project-rainbowcrack.com";
    maintainers = with maintainers; [ tochiaha ];
    mainProgram = "rcrack";
  };
}

so when i change the version and the url to 1.8 and also the hash value, i end up with error. "Running phase: unpackPhase
unpacking source archive /nix/store/mqxjdz0ll4r0d9n8vvnqbljh6dbn55v3-rainbowcrack-1.8-linux64.zip
warning:  /nix/store/mqxjdz0ll4r0d9n8vvnqbljh6dbn55v3-rainbowcrack-1.8-linux64.zip appears to use backslashes as path separators
do not know how to unpack source archive /nix/store/mqxjdz0ll4r0d9n8vvnqbljh6dbn55v3-rainbowcrack-1.8-linux64.zip
error: builder for '/nix/store/z5p57zp0l6bv983c0mz19gjga7yz73kh-rainbowcrack-1.8.drv' failed with exit code 1"
