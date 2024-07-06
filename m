From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sat, 06 Jul 2024 20:00:31 +0000
Message-ID: <324183.rc1667427979@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1666939881@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1666939881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1667427979
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    chmod +x $out/bin/avdump3
> +  '';
> +
> +  dontPatchELF = true;
> +
> +  meta = {
> +    mainProgram = "avdump3";
> +    description = "Tool for extracting audio/video metadata from media files and uploading it to AniDB";

Suggesting an opposite change for this:

```diff
-description = "Tool for extracting audio/video metadata from media files and uploading it to AniDB";
+description = "A tool for extracting audio/video metadata from media files and uploading it to AniDB";
```

Having the description be more explanatory is more valuable than shorting "tool for"
