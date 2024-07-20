From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.osxphotos: init at 0.68.2; python312Packages.{strpdatetime,rich-theme-manager,objexplore,bpylist2,pycodestyle}: init
Date: Sat, 20 Jul 2024 16:20:21 +0000
Message-ID: <326978.c2241197288@nixpkgs.nixlore.dev>
In-Reply-To: <326978@nixpkgs.nixlore.dev>
References: <326978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326978#issuecomment-2241197288
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Hi, I noticed you have created a derivation for objexplore, which is very similar to the one I have in this pr. Since we both authored a version of this package, I was wondering if I could add myself in the maintainers list while rebasing. 

I would like to also replace your `substituteInPlace`:
```nix
  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail '==' '>='
  '';
```
by the `pythonRelaxDeps = [ "blessed" "rich" ];` i used
