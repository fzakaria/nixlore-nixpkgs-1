From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:00:48 +0000
Message-ID: <346043.rc1786839901@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786112806@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786112806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786839901
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +    "man"
> +  ];
> +
> +  srcs = [

Things in the Darwin stdenv bootstrap can’t use `fetchgit` with filters, and I’d rather not fetch a multi-GiB repo for a handful of files. Also, because it’s in the bootstrap, update scripts basically don’t work (because they depend on curl, which is also prohibited in the bootstrap). I agree it would be nice if there were one, but I don’t know what a good approach would be.
