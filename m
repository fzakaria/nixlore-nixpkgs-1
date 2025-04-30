From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 19:40:01 +0000
Message-ID: <403106.rc2069333157@nixpkgs.nixlore.dev>
In-Reply-To: <403106.rc2069127160@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev> <403106.rc2069127160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106#discussion_r2069333157
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
> @@ -88,7 +88,7 @@ python.pkgs.buildPythonApplication rec {
>          --replace-fail "/usr/local/lib/vec0" "${lib.getLib sqlite-vec}/lib/vec0${stdenv.hostPlatform.extensions.sharedLibrary}"
>  
>      ''
> -    + lib.optionalString (stdenv.hostPlatform == "x86_64-linux") ''
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''

Ah I see. Indeed, `availableOn` simply checks `meta.platforms`. I didn't realize it was a transitive that was the issue.

In that case I'd suggest something like `isx86 && isLinux` or if needed `isx86_64 && isLinux`, perhaps with a clarifying comment?:

```nix
(
  # clang-rocm only runs on x86_64-linux
  with stdenv.hostPlatform;
  isx86 && isLinux
)
```

Alternatively, if you know which transitive is the issue, you could pass _that_ to `availableOn`, again with a comment.
