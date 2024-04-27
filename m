From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Sat, 27 Apr 2024 07:30:29 +0000
Message-ID: <289535.rc1581750479@nixpkgs.nixlore.dev>
In-Reply-To: <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1581750479
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  configureFlags = lib.optionals (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) [ "--build=arm" ];
> +
> +  meta = with lib; {
> +    description = "Find Win32 applications";

```suggestion
    description = "Find Win32 applications";
    longDescription = ''
      Miss Identify is a program to find Win32 applications. In
      its default mode it displays the filename of any executable
      that does not have an executable extension (i.e. exe, dll,
      com, sys, cpl, hxs, hxi, olb, rll, or tlb). The program can
      also be run to display all executables encountered,
      regardless of the extension. This is handy when looking
      for all of the executables on a drive. Other options allow
      the user to record the strings found in an executable and
      to work recursively.
    '';
```

Add something like this as the description is too short
