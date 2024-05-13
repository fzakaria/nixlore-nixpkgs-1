From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Mon, 13 May 2024 11:12:53 +0000
Message-ID: <304812.rc1598295888@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.1f4329cde6c6@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.1f4329cde6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1598295888
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -41,6 +48,20 @@ in {
>        storage.blob = mkDefault "blob";
>        resolver.type = mkDefault "system";
>        resolver.public-suffix = mkDefault ["https://publicsuffix.org/list/public_suffix_list.dat"];
> +    } // lib.mkIf (stalwartGreaterOrEqualThan "0.7.0") {

Is there a pre 0.7.0 that can be installed via nixpkgs after that pr?
If no I don't understand why this logic is needed.
