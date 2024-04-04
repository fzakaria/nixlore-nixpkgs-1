From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: fixing cross compiling
Date: Thu, 04 Apr 2024 17:25:35 +0000
Message-ID: <301598.rc1552124754@nixpkgs.nixlore.dev>
In-Reply-To: <301598.patch.1d34371bead2@nixpkgs.nixlore.dev>
References: <301598@nixpkgs.nixlore.dev> <301598.patch.1d34371bead2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301598#discussion_r1552124754
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
> @@ -5,7 +5,6 @@
>  , nixosTests
>  , efibootmgr
>  , openssl
> -, sbsigntool

Should this be completely removed? I don't think so.
The typical Boolean guard looks nice enough:

```nix
, withSbsigntool ? false
, sbsigntool
```
