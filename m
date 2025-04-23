From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: 0.2.0 > 0.2.1
Date: Wed, 23 Apr 2025 20:55:46 +0000
Message-ID: <400919.rc2056860725@nixpkgs.nixlore.dev>
In-Reply-To: <400919.patch.a78b73aefd64@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev> <400919.patch.a78b73aefd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919#discussion_r2056860725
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

(non blocking)

There is also a setup hook called `writableTmpDirAsHomeHook`, which could be used here.

But that might not be helpful if we really need the `.config` part, too.
