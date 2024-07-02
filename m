From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Bug/regression` | Flutter SDK can't be found in Flutter 3.22
Date: Tue, 02 Jul 2024 21:53:51 +0000
Message-ID: <322871.c2204515773@nixpkgs.nixlore.dev>
In-Reply-To: <322871@nixpkgs.nixlore.dev>
References: <322871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322871#issuecomment-2204515773
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @Andreas02-dev for this great investigation!

I think, it is sane to add the following to the flutter derivation:
```nix
# ...
shellHook = ''
  export FLUTTER_ROOT="${pkgs.flutter}"
'';
```

Will this work? I have never tried `shellHook` yet, however I have seen that some packages set extra env vars when they are used in profile/shell. Another question is how to reference self in this hook...
