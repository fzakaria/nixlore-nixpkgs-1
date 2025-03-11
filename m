From: "plxty" <plxty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux) / 4.0.0.5 (darwin)
Date: Tue, 11 Mar 2025 14:07:58 +0000
Message-ID: <354332.c2714432293@nixpkgs.nixlore.dev>
In-Reply-To: <354332@nixpkgs.nixlore.dev>
References: <354332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354332#issuecomment-2714432293
X-GitHub-Login: plxty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Details about the segfault:
>
> ```
> $ lldb ./result/bin/wechat
> (lldb) target create "./result/bin/wechat"
> Current executable set to '/home/leah/coding/nixpkgs/result/bin/wechat' (x86_64).
> (lldb) run
> Process 103844 launched: '/home/leah/coding/nixpkgs/result/bin/wechat' (x86_64)
> Process 103844 stopped
> * thread #43, name = 'mmui::utility::', stop reason = signal SIGSEGV: address not mapped to object (fault address: 0x10)
>     frame #0: 0x000055555e510008 wechat`___lldb_unnamed_symbol227806 + 232
> wechat`___lldb_unnamed_symbol227806:
> ->  0x55555e510008 <+232>: movq   0x10(%rax), %rdx
>     0x55555e51000c <+236>: addq   %rax, %rdx
>     0x55555e51000f <+239>: movl   0x4(%rax), %eax
>     0x55555e510012 <+242>: orq    %rax, %rbx
> ```
What I found is when a message is arrived, the wechat will SIGSEGV immediatly.

After digging for a while, I find the pulseaudio may be the cause, the gdb shows the segfault stackframe contains error log about pulseaudio,
```bash
 (gdb) x/150bc $rsi-0x50
0x560aabe1d67e:	77 'M'	69 'E'	83 'S'	0 '\000'	91 '['	37 '%'	115 's'	93 ']'
0x560aabe1d686:	91 '['	37 '%'	115 's'	58 ':'	37 '%'	100 'd'	93 ']'	0 '\000'
0x560aabe1d68e:	80 'P'	117 'u'	108 'l'	115 's'	101 'e'	65 'A'	117 'u'	100 'd'
0x560aabe1d696:	105 'i'	111 'o'	83 'S'	121 'y'	115 's'	116 't'	101 'e'	109 'm'
0x560aabe1d69e:	58 ':'	58 ':'	111 'o'	112 'p'	101 'e'	110 'n'	95 '_'	114 'r'
0x560aabe1d6a6:	101 'e'	99 'c'	111 'o'	114 'r'	100 'd'	95 '_'	115 's'	116 't'
0x560aabe1d6ae:	114 'r'	101 'e'	97 'a'	109 'm'	32 ' '	102 'f'	97 'a'	105 'i'
0x560aabe1d6b6:	108 'l'	101 'e'	100 'd'	44 ','	32 ' '	115 's'	116 't'	114 'r'
0x560aabe1d6be:	101 'e'	97 'a'	109 'm'	32 ' '	105 'i'	115 's'	32 ' '	110 'n'
0x560aabe1d6c6:	117 'u'	108 'l'	108 'l'	112 'p'	116 't'	114 'r'	46 '.'	0 '\000'
0x560aabe1d6ce:	119 'w'	119 'w'	107 'k'	32 ' '	112 'p'	108 'l'	97 'a'	121 'y'
0x560aabe1d6d6:	32 ' '	115 's'	116 't'	114 'r'	101 'e'	97 'a'	109 'm'	0 '\000'
0x560aabe1d6de:	112 'p'	97 'a'	95 '_'	99 'c'	111 'o'	110 'n'	116 't'	101 'e'
0x560aabe1d6e6:	120 'x'	116 't'	95 '_'	110 'n'	101 'e'	119 'w'	95 '_'	119 'w'
0x560aabe1d6ee:	105 'i'	116 't'	104 'h'	95 '_'	112 'p'	114 'r'	111 'o'	112 'p'
0x560aabe1d6f6:	108 'l'	105 'i'	115 's'	116 't'	0 '\000'	112 'p'	97 'a'	95 '_'
0x560aabe1d6fe:	112 'p'	114 'r'	111 'o'	112 'p'	108 'l'	105 'i'	115 's'	116 't'
0x560aabe1d706:	95 '_'	103 'g'	101 'e'	116 't'	115 's'	0 '\000'	112 'p'	97 'a'
0x560aabe1d70e:	95 '_'	115 's'	97 'a'	109 'm'	112 'p'	108 'l'
```
For solution, I add the `libpulseaudio` to `LD_LIBRARY_PATH`, and it seems to work now,
```nix
    wrapProgram $out/wechat/wechat \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          libGL
          udev
          libpulseaudio
        ]
      }
```
<https://github.com/plxty/n9/blob/1fc4d59eb29b16ed765740b3964154dbd3567883/pkgs/wechat.nix#L115-L122>

And the `udev` is for electron (the wechat applet) to work without SIGABRT.
