From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Sun, 11 Feb 2024 22:25:24 +0000
Message-ID: <262000.c1937893990@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1937893990
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charmoniumQ Hey! I've got the same issue. Building `python3.11-debugpy-1.8.0` stuck at `17%`. I've worked around by overriding the package `debugpy` by setting `doCheck = false`. 
In my case, for an overlay usage, here's my config
```nix
final: prev: with prev; {
  ...
  python3 = lib.recursiveUpdate python3 {
    pkgs = lib.recursiveUpdate python3.pkgs (callPackage ./python3 { });
  };
}
```

After digging a little bit, I've found it was used by [ms-python.python](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix#L32) (at least in my case). I don't know what is the `python3` package for now, but it is different from `python311Packages`, `python310Packages` and I guess `python3Packages`. I've tried override it using them without success. 

After applying the overlay and the `doCheck = false;`, everything works fine on my end :+1: !
