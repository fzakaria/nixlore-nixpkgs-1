From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Tue, 29 Oct 2024 14:19:46 +0000
Message-ID: <351468.rc1820900526@nixpkgs.nixlore.dev>
In-Reply-To: <351468.rc1819303723@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.rc1819303723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1820900526
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    install -D -t $out/bin btrfs-list
> +
> +    wrapProgram $out/bin/btrfs-list --prefix PATH : ${lib.makeBinPath [ btrfs-progs ]}
> +  '';
> +
> +  meta = with lib; {

Like if we write:

```nix
stdenv.mkDerivation rec {
  meta = with lib; {
    changelog = "https://github.com/foo/bar/releases/${version}";
  };
}
```

Then if people change it to `finalAttrs`:

```nix
stdenv.mkDerivation (finalAttrs: {
  meta = with lib; {
    changelog = "https://github.com/foo/bar/releases/${version}";
  };
})
```

There won't be a CI failure, or LSP error, because `lib.version` exists. So they will very probably forget it, and this problem has been corrected treewide before
