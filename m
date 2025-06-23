From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Mon, 23 Jun 2025 14:04:52 +0000
Message-ID: <405793.c2996636498@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2996636498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know what's going on: the package works with

```nix
  # ${gettext}/share/aclocal is gone...
  postPatch = ''
    addToSearchPath "ACLOCAL_PATH" "${gettext}/share/gettext/m4"
  '';
```

I wonder if adding a symlink is enough to fix this. Another stdenv rebuild on the way...
