From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakechroot: apply patch to fix crash in __readlinkat_chk
Date: Sat, 25 Nov 2023 19:29:17 +0000
Message-ID: <269911.rc1405209362@nixpkgs.nixlore.dev>
In-Reply-To: <269911.patch.e446bff28e85@nixpkgs.nixlore.dev>
References: <269911@nixpkgs.nixlore.dev> <269911.patch.e446bff28e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269911#discussion_r1405209362
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fakechroot/default.nix b/pkgs/tools/system/fakechroot/default.nix
> @@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/dex4er/fakechroot/commit/e7c1f3a446e594a4d0cce5f5d499c9439ce1d5c5.patch";
>        sha256 = "sha256-eX6kB4U1ZlXoRtkSVEIBTRjO/cTS/7z5a9S366DiRMg=";
>      })
> +    # pass __readlinkat_chk buffer length
> +    (fetchpatch {
> +      url = "https://github.com/dex4er/fakechroot/pull/115/commits/15479d9436b534cee0115064bd8deb8d4ece9b8c.patch";
> +      sha256 = "sha256-wMIZ3hW5XkRXQYBMADlN6kxhDSiEr84PGWBW+f4b4Ko=";

```suggestion
      hash = "sha256-wMIZ3hW5XkRXQYBMADlN6kxhDSiEr84PGWBW+f4b4Ko=";
```
