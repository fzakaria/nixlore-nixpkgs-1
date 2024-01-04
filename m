From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Thu, 04 Jan 2024 13:47:20 +0000
Message-ID: <278498.rc1441766688@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1441766688
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://bytecodeviewer.com";
> +    description = "A lightweight user-friendly Java/Android Bytecode Viewer, Decompiler & More.";
> +    mainProgram = "bytecode-viewer";
> +    maintainers = with maintainers; [ shard7 d3vil0p3r ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];

Not sure about this again, now that it's built from source but pulls in prebuilt dependencies via Maven. Here's a suggestion from some other packages that use `maven.buildMavenPackage`:
```suggestion
    sourceProvenance = with sourceTypes; [
      fromSource
      binaryBytecode  # deps
    ];
```
