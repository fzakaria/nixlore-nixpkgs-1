From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: 0.2.0 > 0.2.1
Date: Wed, 23 Apr 2025 20:58:33 +0000
Message-ID: <400919.rc2056863932@nixpkgs.nixlore.dev>
In-Reply-To: <400919.rc2056860725@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev> <400919.rc2056860725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919#discussion_r2056863932
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
> @@ -4,29 +4,35 @@
> [...]
> -  vendorHash = "sha256-H2Io1K2LEFmEPJYVcEaVAK2ieBrkV6u+uX82XOvNXj4=";
> +  vendorHash = "sha256-V/VkbJZIzy4KlEPtlTTqdUIPG6lKD+XidNM0NWpATbk=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    export HOME=$TMPDIR
> +    mkdir -p $HOME/.config
> +

thanks for the review btw, I'm down to look into it would you think it might be wise to split the commits? as I mentioned earlier its more of a tradeoff in my opinion but I could split them if you think it is better
