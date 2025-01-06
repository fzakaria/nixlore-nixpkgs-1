From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zerotier desktop UI
Date: Mon, 06 Jan 2025 13:53:07 +0000
Message-ID: <371419.rc1904178521@nixpkgs.nixlore.dev>
In-Reply-To: <371419.patch.598dcc852282@nixpkgs.nixlore.dev>
References: <371419@nixpkgs.nixlore.dev> <371419.patch.598dcc852282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371419#discussion_r1904178521
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix b/pkgs/by-name/ze/zerotierone-desktop-ui/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    cp zerotier-ui.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/zerotier-ui.desktop \
> +      --replace "/usr/bin/zerotier_desktop_ui" "$out/bin/zerotier_desktop_ui" \
> +      --replace "/usr/share/zerotier/ZeroTierIcon.png" "$out/share/zerotier/ZeroTierIcon.png"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/zerotier/DesktopUI";

```suggestion
    downloadPage = "https://github.com/zerotier/DesktopUI/releases";
    homepage = "https://zerotier.com/";
```

If you wish, there are other `meta` attributes that you can use: [Nixpkgs Manual: Standard Meta Attributes](https://nixos.org/manual/nixpkgs/unstable/#sec-standard-meta-attributes).
