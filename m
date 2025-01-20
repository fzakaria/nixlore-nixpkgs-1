From: "asappia" <asappia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Mon, 20 Jan 2025 13:08:04 +0000
Message-ID: <375260.rc1922379560@nixpkgs.nixlore.dev>
In-Reply-To: <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1922379560
X-GitHub-Login: asappia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'ifneq ($(EUID),0)' 'ifneq (1,1)' \
> +      --replace '$(DESTDIR)/usr/local/bin' '$(BINDIR)' \
> +      --replace '$(DESTDIR)/usr/local/man/man1' '$(MANDIR)'
> +  '';
> +
> +  meta = with lib; {

If I do like your suggestion , licenses is not defined. Other nixpkgs uses the same technique 
`with lib;`
What should I do here ?
