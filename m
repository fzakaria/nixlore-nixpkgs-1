From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: 0.2.0 > 0.2.1
Date: Wed, 23 Apr 2025 21:16:38 +0000
Message-ID: <400919.rc2056883763@nixpkgs.nixlore.dev>
In-Reply-To: <400919.rc2056860725@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev> <400919.rc2056860725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919#discussion_r2056883763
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

alrighty, for now im going to keep it as it is but for next times im going to take it into account and again thank you very much for the reviews
I tried locally the writableTmpDirAsHomeHook and seems to work but im going to try it on another machine just in case I had some stuff cached
