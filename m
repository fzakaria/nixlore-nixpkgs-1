From: "erdosxx" <erdosxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: Cannot support fcitx5 input method
Date: Sun, 01 Nov 2026 12:44:08 +0000
Message-ID: <401388.c6558107898@nixpkgs.nixlore.dev>
In-Reply-To: <401388@nixpkgs.nixlore.dev>
References: <401388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401388#issuecomment-6558107898
X-GitHub-Login: erdosxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed above issue for Viber 27.3.0.2 as following overlay code with 
`inputs.nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";`
I think that all inputs, Korean, Janpan and Chinese, from fcitx5 should be working by this patch.
Please apply this patch to main Viber package in NixOS and resolve this issue.

```nix
  fcitx5-qt6 = inputs.nixpkgs-stable.legacyPackages.${system}.qt6Packages.fcitx5-qt;

  viber = prev.viber.overrideAttrs (
    finalAttrs: prevAttrs: {
      postInstall =
        (prevAttrs.postInstall or "")
        + ''
          cp ${fcitx5-qt6}/lib/qt-6/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so \
            $out/opt/viber/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so
          cp ${fcitx5-qt6}/lib/libFcitx5Qt6DBusAddons.so.1 \
            $out/opt/viber/lib/libFcitx5Qt6DBusAddons.so.1
          chmod +w $out/opt/viber/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so
          chmod +w $out/opt/viber/lib/libFcitx5Qt6DBusAddons.so.1

          patchelf --set-rpath "${finalAttrs.libPath}:$out/opt/viber/lib" $out/opt/viber/lib/libFcitx5Qt6DBusAddons.so.1
          patchelf --set-rpath "${finalAttrs.libPath}:$out/opt/viber/lib" $out/opt/viber/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so
        '';
    }
  );
```
