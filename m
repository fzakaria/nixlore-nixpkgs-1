From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-chromecast: fix build by using `buildGo122Module`
Date: Sat, 02 Nov 2024 08:16:10 +0000
Message-ID: <353037.rc1826524230@nixpkgs.nixlore.dev>
In-Reply-To: <353037.patch.a8214534fd42@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev> <353037.patch.a8214534fd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037#discussion_r1826524230
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
> @@ -1,24 +1,44 @@
> [...]
>  
> -  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}" "-X main.date=unknown" ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.rev}"
> +    "-X main.date=unknown"

```suggestion
    "-X=main.version=${version}"
    "-X=main.commit=${src.rev}"
    "-X=main.date=unknown"
```
