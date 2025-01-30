From: "obsoleszenz" <obsoleszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Thu, 30 Jan 2025 16:57:25 +0000
Message-ID: <377421.rc1935957968@nixpkgs.nixlore.dev>
In-Reply-To: <377421.rc1934212617@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.rc1934212617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1935957968
X-GitHub-Login: obsoleszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp xwax  $out/bin/xwax
> +    runHook postInstall
> +  '';
> +

xwax has no version parameter, one could parse it out of `xwax -h` though, but not sure how to do that with versionCheckHook.
```
./result/bin/xwax -h                                                                                                                                           
xwax 1.9 (C) Copyright 2021 Mark Hills <mark@xwax.org>                                                                                                                                     
                                                                                                                                                                                           
This software is supplied WITHOUT ANY WARRANTY; without even the implied                                                                                                                   
warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. This is                                                                                                                   
free software, and you are welcome to redistribute it under certain                                                                                                                        
conditions; see the file COPYING for details.                                                                                                                                              
                                                                                                                                                                                           
Usage: xwax [<options>]                                                                                                                                                                    
                                                                                                                                                                                           
Program-wide options:                                                                                                                                                                      
  -k             Lock real-time memory into RAM                                                                                                                                            
  -q <n>         Real-time priority (0 for no priority, default 80)                                                                                                                        
  -g <s>         Set display geometry (see man page)                                                                                                                                       
  --no-decor     Request a window with no decorations                                                                                                                                      
  -h             Display this message to stdout and exit                                                                                                                                   
                                                                                                                                                                                           
Music library options:                                                                                                                                                                     
  -l <path>      Location to scan for audio tracks                                                                                                                                         
  -s <program>   Library scanner (default '/homeless-shelter/libexec/xwax-scan')                                                                                                           
                                                                                                                                                                                           
Deck options:                                                                                                                                                                              
  -t <name>      Timecode name                                                                                                                                                             
  -33            Use timecode at 33.3RPM (default)                                                                                                                                         
  -45            Use timecode at 45RPM                                                                                                                                                     
  -c             Protect against certain operations while playing                                                                                                                          
  -u             Allow all operations when playing                                                                                                                                         
  --line         Line level signal (default)                                                                                                                                               
  --phono        Tolerate cartridge level signal ('software pre-amp')                                                                                                                      
  -i <program>   Importer (default '/homeless-shelter/libexec/xwax-import')                                                                                                                
  --dummy        Build a dummy deck with no audio device                                                                                                                                   
                                                                                                                                                                                           
ALSA device options:                                                                                                                                                                       
  -a <device>    Build a deck connected to ALSA audio device                                                                                                                               
  --rate <hz>    Sample rate (default is automatic)                                                                                                                                        
  --buffer <n>   Buffer size (default 240 samples)                                                                                                                                         
                                                                                                                                                                                           
JACK device options:                                                                                                                                                                       
  -j <name>      Create a JACK deck with the given name                                                                                                                                    
                                                                                                                                                                                           
MIDI control:                                                                                                                                                                              
  --dicer <dev>   Novation Dicer                                                                                                                                                           
                                                                                                                                                                                           
The ordering of options is important. Options apply to subsequent                                                                                                                          
music libraries or decks, which can be given multiple times. See the                                                                                                                       
manual for details.                                                                                                                                                                        
                                                                                                                                                                                           
Available timecodes (for use with -t):                                                                                                                                                     
  serato_2a (default), serato_2b, serato_cd,                                                                                                                                               
  pioneer_a, pioneer_b,                                                                                                                                                                    
  traktor_a, traktor_b,                                                                                                                                                                    
  mixvibes_v2, mixvibes_7inch                                                                                                                                                              
                                                                                                                                                                                           
See the xwax(1) man page for full information and examples. 
```
Also I think doInstallCheck is not doing anything, as i get following log line when it's enabled:
```
Running phase: installCheckPhase                                                                                                                                                           
no installcheck target in Makefile, doing nothing
```
