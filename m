From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpica-tools: 20240827 -> R09_27_24
Date: Tue, 26 Nov 2024 19:51:02 +0000
Message-ID: <359277.rc1859144795@nixpkgs.nixlore.dev>
In-Reply-To: <359277.patch.752355049b45@nixpkgs.nixlore.dev>
References: <359277@nixpkgs.nixlore.dev> <359277.patch.752355049b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359277#discussion_r1859144795
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
> @@ -46,11 +51,20 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

I'm not opposed to it, but I don't think it's related to nixfmt. Please move that to a separate commit.
