From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 16:53:52 +0000
Message-ID: <412535.rc2118058920@nixpkgs.nixlore.dev>
In-Reply-To: <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev> <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#discussion_r2118058920
X-GitHub-Login: JohnRTitor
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

good catch, this is exactly why we needed this.
