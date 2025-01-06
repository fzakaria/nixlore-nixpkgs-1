From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zerotier desktop UI
Date: Mon, 06 Jan 2025 13:50:04 +0000
Message-ID: <371419.rc1904175086@nixpkgs.nixlore.dev>
In-Reply-To: <371419.patch.598dcc852282@nixpkgs.nixlore.dev>
References: <371419@nixpkgs.nixlore.dev> <371419.patch.598dcc852282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371419#discussion_r1904175086
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix b/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/zerotier
> +    cp target/release/zerotier_desktop_ui $out/bin/
> +    cp ZeroTierIcon.png $out/share/zerotier/
> +    cp zerotier-ui.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/zerotier-ui.desktop \
> +      --replace "/usr/bin/zerotier_desktop_ui" "$out/bin/zerotier_desktop_ui" \
> +      --replace "/usr/share/zerotier/ZeroTierIcon.png" "$out/share/zerotier/ZeroTierIcon.png"

```suggestion
      --replace "/usr/share/zerotier/ZeroTierIcon.png" "zerotier"
```
And if the icon is in the right place, you should be able to skip the path.
