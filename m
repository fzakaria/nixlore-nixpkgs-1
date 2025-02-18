From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Tue, 18 Feb 2025 15:26:45 +0000
Message-ID: <351647.c2666047956@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2666047956
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @damiankorcz Did this happen with the previous 4.x.x drivers?

The Deco LW didn't work with version 4 prior so I never tested it again until you made this recent update.

> There are no new files like fonts in the 4.0.7 driver. There's also no specific file for Deco LW, but possibly it uses one of the other Decos, here's the full list of all the model files:

It appears that the name it's using is "Dec1013" for the Deco LW. I figured it out by exporting the settings and seeing which one was being altered.

> If you have the time, could you try the drivers on another linux distro or maybe on windows?

I have Windows 11 on the same machine and here are the screenshots from the app running on there. Version 4.0.6.241211 on Windows compared to 4.0.7-250117 running on Linux:

![image](https://github.com/user-attachments/assets/faa1c2de-c64e-429b-b570-fd271b94b0a7)
![image](https://github.com/user-attachments/assets/055ff3ed-8baf-4378-8cfc-e43def0fa699)

It appears that the square in the bottom left of the Pen settings is a scratch pad to try out the pen pressure and tilt. That doesn't work on Linux. You can set settings per-app and the window itself is movable. Other possibility why some things are a bit broken is that I'm running Wayland. Might be able to test under X11 if needed.

Not sure how useful this will be, but here is the file tree on Windows for the app:

Windows 11 XPPen Software File Tree
```bash
C:\Program Files\XPPen
│   HuBleLib.dll
│   LGPL version 3.txt
│   libeay32.dll
│   msvcp140.dll
│   PenTablet.exe
│   PentabletUIService.exe
│   Qt5Core.dll
│   Qt5Gui.dll
│   Qt5Network.dll
│   Qt5Svg.dll
│   Qt5Widgets.dll
│   Qt5Xml.dll
│   ssleay32.dll
│   Tipslanguage.ini
│   unins000.dat
│   unins000.exe
│   vcruntime140.dll
│   XPPen.ico
│
├───64
│       devcon.exe
│       DIFxAPI.dll
│       DIFxCmd.exe
│       hidkmdf.sys
│       WdfCoInstaller01009.dll
│       WinTab32.dll
│       XPPenTablet.cat
│       XPPenTablet.inf
│       XPPenTablet.sys
│
├───config
│       config.xml
│       language.ini
│       name_config.ini
│
├───driver
│   └───64
│           dpinst.exe
│           hanvonugeemfilter.cat
│           hanvonugeemfilter.inf
│           hanvonugeemfilter.sys
│           WdfCoinstaller01009.dll
│
├───imageformats
│       qdds.dll
│       qgif.dll
│       qicns.dll
│       qico.dll
│       qjpeg.dll
│       qsvg.dll
│       qtga.dll
│       qtiff.dll
│       qwbmp.dll
│       qwebp.dll
│
├───platforms
│       qwindows.dll
│
└───UI
        ACK05.json
        Artist2215.json
        ArtistPro24.json
        BPG0410L-C.json
        BPG0610L-C.json
        BPG1010L-C.json
        BPH1502B.json
        BPU0908_PH2.json
        CDM1205W-A.json
        Dec1013.json
        Deco01V2.json
        Deco640.json
        DecoMini4.json
        DecoMini7.json
        DecoMini7V2.json
        DecoMW.json
        DecoProM.json
        DecoProMW.json
        DecoProS.json
        DecoProSW.json
        DecoV2.json
        EDN1616U-A.json
        G430.json
        G640.json
        G640S.json
        LDN1302F-A.json
        LDN1816U.json
        LDN2215Q-A.json
        LPH1015F.json
        LPH1315F.json
        LPH1416F-A.json
        LPH1505F.json
        LPH1515F.json
        LPU1215.json
        LPU1505F.json
        LPU1505G.json
        LPU1506U.json
        LPU2210F-A.json
        LPU2410F-A.json
        P126K1W.json
        P1315Pro8K1W.json
        P24RPro20K2W.json
        pen0.json
        pen10.json
        pen101.json
        pen102.json
        pen103.json
        pen104.json
        pen105.json
        pen3.json
        pen4.json
        pen8.json
        pen9.json
        Star03.json
        StarG960.json
```
