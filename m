From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Mon, 28 Oct 2024 02:46:12 +0000
Message-ID: <350777.c2440425924@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2440425924
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like, if the gui is used, it makes sense to have all the binaries in one package since `gpclient` relies on the rest of the binaries to work properly with the gui:
> 
>     * gpclient calls gpservice
>     * which calls gpgui in turn
>     * and so on

Yeah, I see what you're saying.  I think we should provide both a gpl-only no-gui option and an unfree gui-included option, though:

1. add an argument like `includeUnfreeGui ? false` in `default.nix`
2. set `meta.license = if includeUnfreeGui then [ unfree ] else [ gpl3 ];`
3. in `all-packages.nix` add a line like `globalprotect-openconnect_2_withGui = callPackage ../by-name/gl/globalprotect-openconnect_2 { includeUnfreeGui = true; };`
4. and of course don't reference `gpgui` when `includeUnfreeGui` is false.

Declaring a single package with both licenses, like you've done here, just seems odd to me.
