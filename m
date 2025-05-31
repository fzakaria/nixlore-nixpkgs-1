From: "powwu" <powwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archlinux-logout: init at 24.04-01
Date: Sat, 31 May 2025 23:57:45 +0000
Message-ID: <412499.c2926040052@nixpkgs.nixlore.dev>
In-Reply-To: <412499@nixpkgs.nixlore.dev>
References: <412499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412499#issuecomment-2926040052
X-GitHub-Login: powwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't check it carefully, it may need some modifications
> 
> ```
> {
>   lib,
>   python3Packages,
>   fetchFromGitHub,
>   wrapGAppsHook3,
>   betterlockscreen,
>   gobject-introspection,
>   libwnck,
>   bash,
> }:
> 
> python3Packages.buildPythonApplication rec {
>   pname = "archlinux-logout";
>   version = "24.04-01";
>   pyproject = false;
> 
>   src = fetchFromGitHub {
>     owner = "arcolinux";
>     repo = "archlinux-logout";
>     tag = version;
>     hash = "sha256-zSsZsI6mPK7zzfHi00jahO4sAZ4bO2z13DjIom0ouQA=";
>   };
> 
>   nativeBuildInputs = [
>     gobject-introspection
>     wrapGAppsHook3
>   ];
> 
>   buildInputs = [
>     bash
>     libwnck
>   ];
> 
>   dependencies = with python3Packages; [
>     pygobject3
>     distro
>     psutil
>     pycairo
>   ];
> 
>   installPhase = ''
>     runHook preInstall
> 
>     install -Dm755 usr/bin/archlinux-logout $out/bin/archlinux-logout
>     install -Dm755 usr/bin/archlinux-betterlockscreen $out/bin/archlinux-betterlockscreen
>     cp -r usr/share $out/share
>     chmod +x  $out/share/archlinux-betterlockscreen/archlinux-betterlockscreen.py
>     chmod +x  $out/share/archlinux-logout/archlinux-logout.py
>     sed -i '1i #!/usr/bin/env python3' $out/share/archlinux-logout/archlinux-logout.py
>     install -Dm644 etc/archlinux-logout.conf $out/etc/archlinux-logout.conf
>     substituteInPlace $out/bin/archlinux-betterlockscreen \
>       --replace-fail "python3 /usr/share/archlinux-betterlockscreen/archlinux-betterlockscreen.py" '${placeholder "out"}/share/archlinux-betterlockscreen/archlinux-betterlockscreen.py $@'
>     substituteInPlace $out/bin/archlinux-logout \
>       --replace-fail "python3 /usr/share/archlinux-logout/archlinux-logout.py" '${placeholder "out"}/share/archlinux-logout/archlinux-logout.py $@' \
>       --replace-fail " sh" " bash"
>     substituteInPlace $out/share/applications/archlinux-betterlockscreen.desktop \
>       --replace-fail "/usr/bin/" ""
>     substituteInPlace $out/share/archlinux-logout/Functions.py \
>       --replace-fail "parents[3]" "parents[2]" \
>       --replace-fail '"/usr/bin/betterlockscreen"' "True"
>     patchShebangs $out/bin
> 
>     runHook postInstall
>   '';
> 
>   dontWrapGApps = true;
> 
>   makeWrapperArgs = [
>     "\${gappsWrapperArgs[@]}"
>     "--prefix PATH : ${lib.makeBinPath [ betterlockscreen ]}"
>   ];
> 
>   postFixup = ''
>     wrapPythonProgramsIn $out/share/archlinux-logout "$out $pythonPath"
>     wrapPythonProgramsIn $out/share/archlinux-betterlockscreen "$out $pythonPath"
>   '';
> 
>   meta = {
>     description = "Widget displaying a transparent window allowing quick access to various power features";
>     homepage = "https://github.com/arcolinux/archlinux-logout";
>     license = lib.licenses.gpl3Plus;
>     platforms = lib.platforms.linux;
>     mainProgram = "archlinux-logout";
>     maintainers = with lib.maintainers; [ powwu ];
>   };
> }
> ```

This works. I'll force-push this ASAP.
