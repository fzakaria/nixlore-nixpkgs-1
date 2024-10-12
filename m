From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Sat, 12 Oct 2024 20:40:02 +0000
Message-ID: <316526.c2408694444@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2408694444
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how I ended up wrapping the v2 client to make it work in the most painless way I could:
```nix
let

vpnScript = pkgs.stdenv.mkDerivation {
  name="vpn";

  src = pkgs.writeScript "vpn" ''
    #! ${pkgs.bash}/bin/bash

    id

    ${pkgs.gpclient}/bin/gpclient \
        connect \
        --browser ${pkgs.chromium}/bin/chromium \
        https://<redacted> \
        --csd-wrapper ${pkgs.openconnect}/libexec/openconnect/hipreport.sh
  '';

  dontUnpack=true;

  installPhase = ''
    mkdir -p $out/bin
    ln -s $src $out/bin/vpn
  '';
};

in
{
  security.wrappers = {
    vpn = {
      owner = "root";
      group = "root";
      setuid = true;
      setgid = true;
      source = "${vpnScript}/bin/vpn";
    };
  };
}
```
Though for some reason I still have to use `sudo` (actually `sudo -E`) to get it to have elevated permissions -- I'm clearly missing something with how `security.wrappers` is supposed to work.
