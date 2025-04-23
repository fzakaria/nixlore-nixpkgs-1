From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: 0.2.0 > 0.2.1
Date: Wed, 23 Apr 2025 21:08:20 +0000
Message-ID: <400919.rc2056874864@nixpkgs.nixlore.dev>
In-Reply-To: <400919.rc2056860725@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev> <400919.rc2056860725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919#discussion_r2056874864
X-GitHub-Login: wolfgangwalther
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

At this stage, it doesn't make much difference anymore - this PR already has committer attention, and I already went through the changes - so splitting things up would not help the review process anymore. I still think it's "cleaner", but I would not actively suggest (or even block on) that. So up to you, really :)
