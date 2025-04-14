From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: failed to install network library
Date: Mon, 14 Apr 2025 03:26:44 +0000
Message-ID: <391622.c2800380036@nixpkgs.nixlore.dev>
In-Reply-To: <391622@nixpkgs.nixlore.dev>
References: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622#issuecomment-2800380036
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as mentioned on the discorse rolling back to the previous version with an overlay does still work

```nix
bambu-studio = prev.bambu-studio.overrideAttrs (oldAttrs: {
	version = "01.00.01.50";
	src = prev.fetchFromGitHub {
		owner = "bambulab";
		repo = "BambuStudio";
		rev = "v01.00.01.50";
		hash = "sha256-7mkrPl2CQSfc1lRjl1ilwxdYcK5iRU//QGKmdCicK30=";
	};
});
```
