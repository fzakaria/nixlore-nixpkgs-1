From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: init at 25.3.0
Date: Tue, 30 Jul 2024 14:41:08 +0000
Message-ID: <317557.rc1697092757@nixpkgs.nixlore.dev>
In-Reply-To: <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
References: <317557@nixpkgs.nixlore.dev> <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317557#discussion_r1697092757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    hash = "sha256-dXiNU9wPubmlZJesxvQYGvv1ga68wt/rsP6L2sWtYkE=";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./set-exe-paths.patch;
> +      ffmpeg_path = lib.getExe ffmpeg;
> +      yt_dlp_path = lib.getExe yt-dlp;

```suggestion
      ffmpeg = lib.getExe ffmpeg;
      yt_dlp = lib.getExe yt-dlp;
```
