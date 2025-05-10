From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Sat, 10 May 2025 21:31:18 +0000
Message-ID: <343456.c2869162981@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2869162981
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch series also fixes the issue: https://github.com/musescore/MuseScore/pull/25016

Overlay:
```nix
musescore = final: prev: prev.musescore.overrideAttrs (old: {
  src = final.fetchFromGitHub {
    owner = "musescore";
    repo = "MuseScore";
    rev = "e0ed76d4e5bce38df5cb30e27a7c9a6f65990125";
    sha256 = "sha256-niCsWzN5cV49O+Mds0Mz13OyeEFZ+sfk0MbPeit0NUs=";
  };
  patches = [];
});
```
