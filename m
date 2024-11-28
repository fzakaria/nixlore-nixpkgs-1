From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:02:06 +0000
Message-ID: <341095.rc1862716745@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.3a423079db07@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.3a423079db07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862716745
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/depotdownloader_2_5_0/default.nix b/pkgs/build-support/fetchsteam/depotdownloader_2_5_0/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "Steam depot downloader utilizing the SteamKit2 library";
> +    changelog = "https://github.com/SteamRE/DepotDownloader/releases/tag/DepotDownloader_${version}";
> +    license = licenses.gpl2Only;
> +    maintainers = [ maintainers.babbaj ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
> +    mainProgram = "DepotDownloader";
> +  };

```suggestion
  meta = {
    description = "Steam depot downloader utilizing the SteamKit2 library";
    changelog = "https://github.com/SteamRE/DepotDownloader/releases/tag/DepotDownloader_${version}";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ babbaj ];
    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
    mainProgram = "DepotDownloader";
  };
```
Nitpick
