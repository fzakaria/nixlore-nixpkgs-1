From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Wed, 15 May 2024 14:02:49 +0000
Message-ID: <310343.rc1601715315@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1598353774@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1598353774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1601715315
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/with-extensions.nix b/pkgs/tools/security/ghidra/with-extensions.nix
> @@ -0,0 +1,29 @@
> [...]
> +       pkgs.ghidra.withExtensions (p: with p; [
> +         ghostrings
> +       ]);
> +       => /nix/store/3yn0rbnz5mbrxf0x70jbjq73wgkszr5c-ghidra-with-extensions-10.2.2
> +  */
> +  withExtensions = f: (symlinkJoin {
> +    name = "ghidra-with-extensions-${lib.getVersion ghidra}";
> +    paths = [ ghidra ] ++ (f allExtensions);

Okay, if I understood you correctly, the new version should do what you want?
