From: "harryprayiv" <harryprayiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Filebot 5.1.5 package fails to load mediainfo library
Date: Wed, 02 Apr 2025 03:06:20 +0000
Message-ID: <368637.c2771229333@nixpkgs.nixlore.dev>
In-Reply-To: <368637@nixpkgs.nixlore.dev>
References: <368637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368637#issuecomment-2771229333
X-GitHub-Login: harryprayiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken.  Here's how I handled it with an overlay:

```
  filebotOverlay = final: prev: let
    pinnedNixpkgs = import (builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/5171d7b0a9fbaaf216c873622eb5115b6db97957.tar.gz";
      sha256 = "sha256:0zdspr78nz9c7c9bjq0zzvfrkfb0r5i3cygp98sxs9z5jrw63ajs"; 
    }) { 
      inherit (prev) system; 
      config = prev.config;
      overlays = [];
    };
  in {
    filebot = pinnedNixpkgs.filebot;
  };
```
