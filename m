From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 01 Mar 2024 14:05:49 +0000
Message-ID: <289642.rc1509059026@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1509059026
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/bin
> +    mv $out/deltatouch $out/bin
> +    cp --no-preserve=mode ${libdeltachat}/lib/libdeltachat.so $out/lib/libdeltachat.so
> +    cp --no-preserve=mode ${quirc}/lib/libquirc.so.1.0 $out/lib/libquirc.so.1.2
> +  '';
> +
> +  qtWrapperArgs = [
> +    ''--set CLICKABLE_DESKTOP_MODE y'' # Hack to make sending/receiving messages work, we don't use clickable

In the used `src`, the only use of this that I can find is commented-out code.
```cpp
bool DeltaHandler::isDesktopMode()
{
//    // checks if the app is running in desktop mode, i.e.
//    // via 'clickable desktop'. Clickable sets the
//    // env var CLICKABLE_DESKTOP_MODE in that case.
//    QProcessEnvironment procenv = QProcessEnvironment::systemEnvironment();
//    QStringList sysvarlist = procenv.keys();
//    for (int i = 0; i < sysvarlist.size(); ++i) {
//        if (sysvarlist.at(i) == "CLICKABLE_DESKTOP_MODE") {
//            return true;
//        }
//    }
    return true;
}
```
Am I missing a usage for this, or is it just in preparation of an eventual switch to a branch where this might become necessary?
