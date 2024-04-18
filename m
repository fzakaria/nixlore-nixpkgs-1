From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Thu, 18 Apr 2024 14:01:55 +0000
Message-ID: <301821.c2063941846@nixpkgs.nixlore.dev>
In-Reply-To: <301821@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#issuecomment-2063941846
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301821` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hypseus-singe

Alright, after struggling a little bit, I finally was able to get this working. The gist was I couldn't use `hypseus`, as it always resulted in a failure:
```
hypseus singe vldp -framefile /home/keenan/.daphne/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.daphne/singe/johnnyrock/johnnyrock.singe -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse -homedir ~/.daphne/ -datadir ~/.daphne/

Invalid game selected
```
I had to use `hypseus.bin` instead:
```
hypseus.bin singe vldp -framefile /home/keenan/.daphne/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.daphne/singe/johnnyrock/johnnyrock.singe -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse -homedir ~/.daphne/ -datadir ~/.daphne/
[version] Hypseus Singe: v2.11.2
[console] Setting alternate home dir: /home/keenan/.daphne/
2024-04-18 08:53:29.890 INFO  [242393] [reset_logfile@343] Version v2.11.2
2024-04-18 08:53:29.890 INFO  [242393] [reset_logfile@347] Command line: /nix/store/ga9fgvz3amrpi51635s33qxnlkj51728-hypseus-singe-2.11.2/share/hypseus-singe/hypseus.bin singe vldp -framefile /home/keenan/.daphne/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.daphne/singe/johnnyrock/johnnyrock.singe -fullscreen -volume_nonvldp 5 -volume_vldp 20 -js_range 5 -manymouse -homedir /home/keenan/.daphne/ -datadir /home/keenan/.daphne/
2024-04-18 08:53:29.890 INFO  [242393] [reset_logfile@348] CPU : AMD || Mem : 32000 megs
sh: line 1: lspci: command not found
2024-04-18 08:53:29.896 INFO  [242393] [reset_logfile@349] OS : Linux 6.8 || Video : Unknown video
2024-04-18 08:53:29.903 INFO  [242393] [reset_logfile@350] RGB2YUV Function: C
2024-04-18 08:53:29.903 INFO  [242393] [reset_logfile@356] Line Blending Function: C
2024-04-18 08:53:29.903 INFO  [242393] [reset_logfile@363] Audio Mixing Function: C
2024-04-18 08:53:34.219 INFO  [242393] [SDL_input_init@505] No joysticks detected
2024-04-18 08:53:34.219 WARN  [242393] [CFG_Keys@330] hypinput.ini not found, using defaults
2024-04-18 08:53:34.219 INFO  [242393] [manymouse_init_mice@335] Using ManyMouse for mice input.
2024-04-18 08:53:34.478 INFO  [242393] [manymouse_init_mice@356] Found 2 mice devices:
2024-04-18 08:53:34.478 INFO  [242393] [manymouse_init_mice@365] #0: 8BitDo 8BitDo Retro Keyboard
2024-04-18 08:53:34.478 INFO  [242393] [manymouse_init_mice@365] #1: Logitech G502 X LS
2024-04-18 08:53:37.700 INFO  [242393] [video::notify_stats@2108] Viewport Stats:|w:640x480|v:640x480|o:320x240|l:2560x1440|o
2024-04-18 08:53:38.700 INFO  [242393] [ldp_vldp::read_frame_conversions@1031] Framefile parse succeeded. Video/Audio directory is: /home/keenan/.daphne/singe/johnnyrock/./
2024-04-18 08:53:38.700 WARN  [242393] [printnotice@70] Parsing video file(s). This may take a while.
2024-04-18 08:53:54.953 INFO  [242393] [printline@95] Starting Singe version 1.88
2024-04-18 08:53:55.004 INFO  [242393] [printline@95] SINGE: Singe version compatible with ratio adjustment.
2024-04-18 08:53:55.878 INFO  [242393] [video::notify_stats@2108] Viewport Stats:|w:640x480|v:720x480|o:360x240|l:2560x1440|o
2024-04-18 08:53:57.965 INFO  [242393] [printline@95] SINGE: Playing CDROM version 1.0b
```
Something with wrapping?

Before this worked, though, I had to do a few prerequisite steps:

- Create the data directories:
``` bash
mkdir -p ~/.daphne/roms ~/.daphne/ram ~/.daphne/vldp
mkdir -p ~/.daphne/vldp_dl ~/.daphne/singe
```
- Copy the stuff from the nix store /share/hypseus-singe to ~/.daphne, otherwise it'd complain about missing files, specifically the pics directory. Any combination of --datadir and --homedir didn't resolve it. It seemingly has to be in the user's home directory.
- Download and extract the hypseus singe data '00-singe1' directory contents to ~/.daphne/singe
- Drop in the _stuff_ to make the game work.

Did not try other games. Definitely an emulator to use with a frontend.
