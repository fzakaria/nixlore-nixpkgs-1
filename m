From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Studio not working in Vinegar?
Date: Thu, 08 Feb 2024 20:45:08 +0000
Message-ID: <282315.c1934905712@nixpkgs.nixlore.dev>
In-Reply-To: <282315@nixpkgs.nixlore.dev>
References: <282315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282315#issuecomment-1934905712
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ryoschin 
`postInstall` need to also be overriden:
```nix
  (pkgs-unstable.vinegar.overrideAttrs (self: {
    buildInputs =
      map (v: if v.pname != "wine-wow" then v else pkgs-gaming.wine-ge)
      self.buildInputs;
    postInstall = ''
      wrapProgram $out/bin/vinegar \
        --prefix PATH : ${lib.makeBinPath [gamePkgs.wine-ge]}
      '';
  }))
```
