From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotools conflicts with sox
Date: Tue, 19 Dec 2023 15:18:07 +0000
Message-ID: <275392.c1862965306@nixpkgs.nixlore.dev>
In-Reply-To: <275392@nixpkgs.nixlore.dev>
References: <275392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275392#issuecomment-1862965306
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right.. It would be more of a surprise to find a binary missing. But a "play" command in the env, to me at least, feels more audio-like than a go playground. One alternative might be -- like we do for gopls, we separate the play package out into -- say -- goplay. But I don't totally like that either.

Perhaps we could close this, and I'll resolve the collision in my home manager settings:
```
home.packages = let
    gotools = pkgs.gotools.overrideAttrs (finalAttrs: previousAttrs: {
      postInstall = previousAttrs.postInstall + ''
        mv $out/bin/play $out/bin/goplay
      '';
    });
  in [ gotools ];
```
