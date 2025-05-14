From: "Vixenin" <Vixenin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-24.11] wlx-overlay-s: 25.3.0 -> 25.4.2"
Date: Wed, 14 May 2025 20:30:31 +0000
Message-ID: <407005.c2881485614@nixpkgs.nixlore.dev>
In-Reply-To: <407005@nixpkgs.nixlore.dev>
References: <407005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407005#issuecomment-2881485614
X-GitHub-Login: Vixenin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you don't need to revert to the older version, an 'easy fix' is actually to change your postPatch to this:

```
  postPatch = ''
    substituteAllInPlace src/res/watch.yaml \
      --replace '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'

    # Fix for &mut in const fn
    find src -type f -name '*.rs' -exec sed -i -E \
      's/^(\s*)(pub \s*)?(unsafe \s*)?const fn (\w+)\(&mut self/\1\2\3fn \4(\&mut self/g' {} \;
  '';
```
