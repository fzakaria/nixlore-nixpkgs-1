From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 13:39:48 +0000
Message-ID: <285660.c1927035376@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1927035376
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably written to `/usr/lib`.
(The image shows `/var/lib`, but this is because a patch has been applied for nixos.)

![image](https://github.com/NixOS/nixpkgs/assets/24451978/9acca3d4-b0c5-41a6-a86f-926c34912acb)

Even if you look at the `install.sh` that exists in the tar.gz of xp-pen-driver, it just copies `App/usr/lib` to `/usr/lib`, so the config in it is I think it's changing.
In fact, the changed format and the `strace` format seem to be the same.

diff of config before and after changes
(config exists under /var/lib/pentablet, here /var/lib is not buildFHSEnv but /var/lib of the actual host and is tested with its own package based on xppen-unwrapped.)
```diff
29,32c29,32
<         <T_0 W="172" X="274" Y="72" H="98"/>
<         <T_1 W="50" X="314" Y="86" H="91"/>
<         <T_2 W="172" X="233" Y="72" H="98"/>
<         <T_3 W="51" X="315" Y="66" H="91"/>
---
>         <T_0 H="98" W="172" X="274" Y="72"/>
>         <T_1 H="91" W="50" X="314" Y="86"/>
>         <T_2 H="98" W="172" X="233" Y="72"/>
>         <T_3 H="91" W="51" X="315" Y="66"/>
37c37
<         <PenBtn1 id="0" Actid="207"/>
---
>         <PenBtn1 Actid="207" id="0"/>
46,51c46,51
<         <K1 Show="1" id="0" Motid="1" Actid="1"/>
<         <K2 Show="1" id="0" Motid="2" Actid="2"/>
<         <K3 Show="1" id="0" Motid="3" Actid="3"/>
<         <K4 Show="1" id="0" Motid="4" Actid="6"/>
<         <K5 Show="1" id="0" Motid="5" Actid="101"/>
<         <K6 Show="1" id="0" Motid="6" Actid="105"/>
---
>         <K1 Show="1" Actid="1" Motid="1" id="0"/>
>         <K2 Show="1" Actid="2" Motid="2" id="0"/>
>         <K3 Show="1" Actid="3" Motid="3" id="0"/>
>         <K4 Show="1" Actid="6" Motid="4" id="0"/>
>         <K5 Show="1" Actid="101" Motid="5" id="0"/>
>         <K6 Show="1" Actid="105" Motid="6" id="0"/>
115,118c115,118
<         <T_0 W="163" X="272" Y="69" H="102"/>
<         <T_1 W="53" X="313" Y="87" H="86"/>
<         <T_2 W="163" X="241" Y="71" H="102"/>
<         <T_3 W="53" X="313" Y="69" H="86"/>
---
>         <T_0 H="102" W="163" X="272" Y="69"/>
>         <T_1 H="86" W="53" X="313" Y="87"/>
>         <T_2 H="102" W="163" X="241" Y="71"/>
>         <T_3 H="86" W="53" X="313" Y="69"/>
123,124c123,124
<         <PenBtn1 id="0" Actid="207"/>
<         <PenBtn2 id="0" Actid="209"/>
---
>         <PenBtn1 Actid="207" id="0"/>
>         <PenBtn2 Actid="209" id="0"/>
133,138c133,138
<         <K1 Show="1" id="0" Motid="7" Actid="1"/>
<         <K2 Show="1" id="0" Motid="8" Actid="2"/>
<         <K3 Show="1" id="0" Motid="1" Actid="6"/>
<         <K4 Show="1" id="0" Motid="5" Actid="21"/>
<         <K5 Show="1" id="0" Motid="3" Actid="22"/>
<         <K6 Show="1" id="0" Motid="4" Actid="101"/>
---
>         <K1 Show="1" Actid="1" Motid="7" id="0"/>
>         <K2 Show="1" Actid="2" Motid="8" id="0"/>
>         <K3 Show="1" Actid="6" Motid="1" id="0"/>
>         <K4 Show="1" Actid="21" Motid="5" id="0"/>
>         <K5 Show="1" Actid="22" Motid="3" id="0"/>
>         <K6 Show="1" Actid="101" Motid="4" id="0"/
```
