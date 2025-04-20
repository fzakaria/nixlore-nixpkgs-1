From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: use fixed-point mkDerivation
Date: Sun, 20 Apr 2025 18:39:09 +0000
Message-ID: <399829.c2817288648@nixpkgs.nixlore.dev>
In-Reply-To: <399829@nixpkgs.nixlore.dev>
References: <399829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399829#issuecomment-2817288648
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabianhjr @jpaju @Tomahna 


This is a relatively simple change that just makes `extraJavaOpts` more usable i.e. 
```
  metals = root.pkgs.metals-patched.overrideAttrs (prev: {
    extraJavaOpts = "${prev.extraJavaOpts} -Dmetals.client=emacs";
  });
```

This now works, whereas previously it required also reimplementing `installPhase`.
