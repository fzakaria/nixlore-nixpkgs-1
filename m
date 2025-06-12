From: "vaavaav" <vaavaav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Thu, 12 Jun 2025 13:20:36 +0000
Message-ID: <414318.rc2142722695@nixpkgs.nixlore.dev>
In-Reply-To: <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev> <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#discussion_r2142722695
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  unpackPhase = ''
> +    ostree init --repo=pteid --mode=archive-z2
> +    ostree static-delta apply-offline --repo=pteid ${src}
> +    ostree checkout --repo=pteid -U $(echo pteid/objects/*/*.commit | sed -E "s/.*\/([^\/]+)\/([^\/]+)\.commit$/\1\2/") pteid_out
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;

I'm trying to understand, could you clarify why?
