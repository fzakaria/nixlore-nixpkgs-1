From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by default"
Date: Wed, 02 Jul 2025 19:35:15 +0000
Message-ID: <406148.c3029096792@nixpkgs.nixlore.dev>
In-Reply-To: <406148@nixpkgs.nixlore.dev>
References: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148#issuecomment-3029096792
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use this overlay:

```nix
final: prev: {
  code-cursor = prev.code-cursor.overrideAttrs (_final: prev: {
    nativeBuildInputs = prev.nativeBuildInputs ++ [ final.makeWrapper ];
    postFixup = (prev.postFixup or "") + ''
      wrapProgram $out/bin/cursor --unset NIXOS_OZONE_WL
    '';
  });
}
```

Note that this wraps it the second time, which normally isn't desired.

Or, simply `alias cursor="(unset NIXOS_OZONE_WL; cursor)"`
