From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Thu, 23 Jan 2025 06:53:49 +0000
Message-ID: <343456.c2608998831@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2608998831
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will not be fixed until this up-stream pull request is completed and merged.

https://github.com/musescore/MuseScore/pull/25468

this is because in nixpkgs we updated the KDDockWidgets dependancy to v2 before upstream musescore had breaking the panels (and other things) this was because Qt 6.5+ updated the dependancy which is confusing because usually versioning numbers should follow this system:
```  
version 1.1.1   (M.m.p)
Major.minor.patch
Major changes should be done by bumping the first number showing that breaking changes have happened
Minor changes should be non-breaking to all under that major change number

```
this did not happen here
