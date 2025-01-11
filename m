From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Sat, 11 Jan 2025 18:33:16 +0000
Message-ID: <372614.c2585368926@nixpkgs.nixlore.dev>
In-Reply-To: <372614@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#issuecomment-2585368926
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the same error, but I can open files just fine. I set `GTK_USE_PORTAL=1` which might be related.

The is an similar recommendation in an [Ultimaker forum post](https://community.ultimaker.com/topic/44396-cura-crashes-when-trying-to-use-open-files-arch-linux/?do=findComment&comment=332865): 

```
-platformtheme gtk3
```

Which works for me

`nix run github:pbek/nixpkgs/feature/cura-appimage#cura-appimage --refresh -- -platformtheme gtk3`

If this flag is required for Cura to run on NixOs maybe we should set it via `makeWrapper` ?
