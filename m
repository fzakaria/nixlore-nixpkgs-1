From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/zapret: init
Date: Tue, 06 Aug 2024 19:33:24 +0000
Message-ID: <327903.c2272003941@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903#issuecomment-2272003941
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that we can do something with files, that meant to be changed except config. We can put this in package options, but that will be nasty
```nix
package = pkgs.zapret.override {
  zapret-hosts-user = ''
    site1
    site2
    ...
  '';
};
```
We can change files in package source so it will look in /etc/zapret rather than in $ZAPRET_BASE/ipset, but that's too much changes. I will create an issue in zapret.

For now you can use even nastier method
```nix
package = pkgs.zapret.overrideAttrs (prev: {
  installPhase = ''
    ${prev.installPhase}
    
    cat << EOF > $out/usr/share/zapret/ipset/needed-file
      needed-configuration
    EOF
  '';
});
```
