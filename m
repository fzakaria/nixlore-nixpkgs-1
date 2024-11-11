From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 00:57:26 +0000
Message-ID: <354396.rc1835840263@nixpkgs.nixlore.dev>
In-Reply-To: <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1835840263
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  apple-sdk_11,
> +}:
> +
> +let
> +  version = "7.0.1";
> +in
> +
> +(ffmpeg_7-full.override {

Please just

```suggestion
(ffmpeg-headless.override {
```

We're moving jellyfin-ffmpeg over too: https://github.com/NixOS/nixpkgs/pull/354936/

If you know of any special flags that you need which the regular ffmpeg does not offer, please just explicitly enable them. (You don't need to go as far as I did though, jellyfin appears to have put quite a bit of work into figuring out which exact flags they want.)
