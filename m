From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Mon, 13 May 2024 11:59:13 +0000
Message-ID: <310343.rc1598353774@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.204a20a512c2@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.204a20a512c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1598353774
X-GitHub-Login: roblabla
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

Sorry I was a bit unclear. My point was that with the change to add the extensions to `findDefaultApplicationRootDirs`, we should be able to remove `ghidra` from this symlinkJoin. Ghidra will look for extensions in both its home directory and the NIX_GHIDRAHOME, so there's no need to symlink the entire ghidra here.
