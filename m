From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] zed-editor: remove package
Date: Thu, 22 Aug 2024 16:44:04 +0000
Message-ID: <336568.rc1727484640@nixpkgs.nixlore.dev>
In-Reply-To: <336568.patch.213edbbcfed0@nixpkgs.nixlore.dev>
References: <336568@nixpkgs.nixlore.dev> <336568.patch.213edbbcfed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336568#discussion_r1727484640
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1408,6 +1408,7 @@ mapAliases ({
>    ### Z ###
>  
>    zabbix40 = throw "'zabbix40' has been removed as it has reached end of life"; # Added 2024-01-07
> +  zed-editor = throw "The version of 'zed-editor' previously in nixos-24.05 is outdated and should not be used (and newer versions cannot be backported as they require rust>=1.80 which is not present on this channel). Please install it from a more recent nixpkgs channel.";

"should not be used" implies that it "could be" used, if someone wants it.

Explicitly mention that `zed-editor` has been removed from nixos-24.05.

```suggestion
  zed-editor = throw "'zed-editor' has been removed from nixos-24.05 since it was outdated (and newer versions cannot be backported as they require rust>=1.80 which is not present on this channel). Please install it from a more recent nixpkgs channel like nixos-unstable.";
```
