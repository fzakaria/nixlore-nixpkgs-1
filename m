From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.4.0 -> 0.5.1
Date: Tue, 17 Sep 2024 14:09:07 +0000
Message-ID: <342392.rc1763321712@nixpkgs.nixlore.dev>
In-Reply-To: <342392.patch.7ca008e7b8d3@nixpkgs.nixlore.dev>
References: <342392@nixpkgs.nixlore.dev> <342392.patch.7ca008e7b8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342392#discussion_r1763321712
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage rec {

> I'm going to approve this with the caveat that this only works with the `fuzzel` available in unstable (`1.11.0`+), since it requires the 2 new command line options: `--no-sort` and `--counter`:

If that's a concern, you could add an assertion checking fuzzel's version, like so:

```suggestion
assert lib.versionAtLeast fuzzel.version "1.11.0";
rustPlatform.buildRustPackage rec {
```
