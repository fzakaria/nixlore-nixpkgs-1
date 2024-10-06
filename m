From: "kidanger" <kidanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyproj: change data dir priorities
Date: Sun, 06 Oct 2024 14:52:00 +0000
Message-ID: <282139.c2395467899@nixpkgs.nixlore.dev>
In-Reply-To: <282139@nixpkgs.nixlore.dev>
References: <282139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282139#issuecomment-2395467899
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've skimmed very quickly the conversation, and I think there's a misunderstanding. We are talking from a packager POV and snowman2 is thinking about an end-user using the library.
> 
> unless _I'm_ the one misunderstanding it, and you really wanted a different proj dir when using this package?

Yes, here is an example of what I used when packaging an application to docker: (might be outdated)
```nix
proj_data = pkgs.stdenv.mkDerivation {
  name = "proj_data";
  dontUnpack = true;
  installPhase = ''
    mkdir $out
    cp ${pkgs.fetchurl {
      url = "https://github.com/OSGeo/PROJ-data/raw/a810a6d00ef4e16186e5db9abebb05ca14f2155d/us_nga/us_nga_egm96_15.tif";
      hash = "sha256-20kwJ1YsmwBNciD6iB9WA62tpOHFApuTP6feRUew540=";
    }} $out/us_nga_egm96_15.tif
    cp -ra ${pkgs.proj}/share/proj/* $out
  '';
  outputHashAlgo = "sha256";
  outputHashMode = "recursive";
  outputHash = "sha256-wIwdjOz80BHv0I0E83szpIcgzkw6stVMPOSkTBnaACc=";
};
```
And adding `PROJ_DATA=${proj_data}` to the environment variables of the docker image (along with the patch of this PR).

But it's a bit too complex and there might be a simpler way.
