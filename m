From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Wed, 15 May 2024 20:13:58 +0000
Message-ID: <304812.rc1602192451@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.02c18cc8f6c5@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.02c18cc8f6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1602192451
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +, stdenv
> +, darwin
> +, nix-update-script
> +, nixosTests
> +, rocksdb_8_11
> +}:
> +
> +let

That file looks for me quite the same like the stalwart-mail_0_6. Correct me if i am wrong here.
But cant we just override the versions, so that we dont have to keep 2 times mostly identical build instructions?

So we could keep the "newer" stalwart package in the package thing and override to the 0_6 in the top-level/all-pckage, cant we?

edit: that seems also to be the way of doing that for the rocksdb, which has quite some versions exposed on top level
