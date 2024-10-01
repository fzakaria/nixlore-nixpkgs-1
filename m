From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init at 0.8.7
Date: Tue, 01 Oct 2024 18:56:15 +0000
Message-ID: <345714.rc1783346369@nixpkgs.nixlore.dev>
In-Reply-To: <345714.patch.7552231e3555@nixpkgs.nixlore.dev>
References: <345714@nixpkgs.nixlore.dev> <345714.patch.7552231e3555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345714#discussion_r1783346369
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +      }
> +      .${system} or throwSystem;
> +  };
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "waveterm";
> +      exec = pname + " --no-sandbox %U";

```suggestion
      exec = "waveterm --no-sandbox %U";
```

executable name, unlikely to change, and using pname here is risky
