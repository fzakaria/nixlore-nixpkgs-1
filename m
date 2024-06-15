From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 15 Jun 2024 20:02:25 +0000
Message-ID: <315139.rc1641434838@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1641434838
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    desktopName = "Finamp";
> +    genericName = "Music Player";
> +    exec = "finamp";
> +    icon = "finamp";
> +    startupWMClass = "finamp";
> +    comment = "An open source Jellyfin music player";
> +    categories = [
> +      "Audio"

Just noticed this while building:

```
/nix/store/5ddf158z5769lbw9biq97npk0sxfd061-Finamp.desktop/share/applications/Finamp.desktop: error: (will be fatal in the future): value item "Audio" in key "Categories" in group "Desktop Entry" requires another category to be present among the following categories: AudioVideo
```

Adding `AudioVideo` to the categories should fix it.
