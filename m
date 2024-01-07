From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytype: init at 2023.11.29;
Date: Sun, 07 Jan 2024 00:14:10 +0000
Message-ID: <272787.c1879888090@nixpkgs.nixlore.dev>
In-Reply-To: <272787@nixpkgs.nixlore.dev>
References: <272787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272787#issuecomment-1879888090
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe it's because the `ninja` in `propagatedBuildInputs` is the ninja package, not the application
> 
> You can reference both the application (`pkgs.ninja`) and the Python package (`pkgs.python3.pkgs.ninja`) independently.

I tried that right now using
```nix
{
# other imports
, pkgs
}:

propagatedBuildInputs = [
  # other build inputs
  ninja # i assume this comes from pythonPackages
  pkgs.ninja 
]
```

still the same issue, unfortunately. i must have missed something here
