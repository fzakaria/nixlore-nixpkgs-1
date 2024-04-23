From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc-ut: package ut dictionary
Date: Tue, 23 Apr 2024 22:47:16 +0000
Message-ID: <296035.c2073600036@nixpkgs.nixlore.dev>
In-Reply-To: <296035@nixpkgs.nixlore.dev>
References: <296035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296035#issuecomment-2073600036
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think it is cleaner to separate the dictionary (which can be viewed as a derivation producing the dictionary file) from the build of ibus. For example, on my NixOS configuration I have a single derivation for [mozcdic-ut](https://github.com/stephen-huan/nixos-config/blob/master/pkgs/tools/inputmethods/mozcdic-ut/default.nix) which is [exposed](https://github.com/stephen-huan/nixos-config/blob/master/pkgs/top-level/default.nix) as
```nix
mozcdic-ut = callPackage ../tools/inputmethods/mozcdic-ut {
  alt-cannadic = true;
  edict = true;
  neologd = true;
  skk-jisyo = true;
  sudachidict = true; # overwrite pkgs.sudachidict
};
```
and then the attribute `ibus-engines.mozc-ut` is created through the [overlay](https://github.com/stephen-huan/nixos-config/blob/master/overlays/ibus-engines.nix)
```nix
final: prev:


let
  self = prev.ibus-engines;
  mozcdic = final.mozcdic-ut;
in
{
  ibus-engines = self // {
    mozc-ut = final.ibus-engines.mozc.overrideAttrs (previousAttrs: {
      preBuild = previousAttrs.preBuild or "" + ''
        # Add the UT dictionary
        cat ${mozcdic}/mozcdic-ut.txt >> data/dictionary_oss/dictionary00.txt
      '';
    });
  };
}
```
separating the dictionary from the build of ibus.
