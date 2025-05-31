From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 17:00:03 +0000
Message-ID: <412535.rc2118061606@nixpkgs.nixlore.dev>
In-Reply-To: <412535.rc2118058920@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev> <412535.rc2118058920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#discussion_r2118061606
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -217,16 +217,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Mail indexer";
>      homepage = "https://notmuchmail.org/";
> -    changelog = "https://git.notmuchmail.org/git?p=notmuch;a=blob_plain;f=NEWS;hb=${version}";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [
> +    changelog = "https://git.notmuchmail.org/git?p=notmuch;a=blob_plain;f=NEWS;hb=${finalAttrs.version}";

Yes, it's a real pain.
