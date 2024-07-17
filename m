From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyalog: isolates (parallel forEach and co) appear to be broken
Date: Wed, 17 Jul 2024 10:27:43 +0000
Message-ID: <316439.c2232971792@nixpkgs.nixlore.dev>
In-Reply-To: <316439@nixpkgs.nixlore.dev>
References: <316439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316439#issuecomment-2232971792
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Phew, finally found it! The issue was with the `APLProcess` class, which auto-crashed when created. I redirected its output to a file, and it turns out that because I didn't patch `dyalog.rt` to require `ncurses` it wasn't able to load it, thus erroring out.
> > 
> > 
> > This is awesome, thanks for the incredibly fast response/fix time. I suspected it was something like this I initially thought that maybe some of the libraries weren't copied over since the nix expression is a little pickier than just cp *.so $out/lib but upon fixing that nothing change really. Usually knowing when to apply patchelf is quite clear as software will let you know if a library is missing so throwing ldd against it generally gives some pretty good insight.
> > Though if you'd like sharing this information, would you mind telling me how you found out? Was it just intuition or did you use some sort of tool to debug it to come to the conclusion that this may be the issue. As i couldn't really get hold of logs making any sense when I tried it. This would be quite interesting to me as I most likely will get to fix more dyalog stuff in the future.
> 
> First of all, I somehow got my hand on the `aplcore` file that lists where it crashed exactly, then looked through it, found the definitions in the namespace explorer. It looked like it was supposed to start some processes and then connect to them, however they exited immediately. I was able to verify this by printing `procs.HasExited` in `isolate.ynys.InitProcesses`. `procs` is an array of new `APLProcess` objects, so I looked up the docs, and it turns out you can specify an OutFile, which specifies where a process should dump its logs (its the 5th parameter of `⎕NEW APLProcess`), so I overrode that to point to some known location. That file contained the following:
> 
> ```
> Unable to load terminfo library:
> libncurses.so.5: cannot open shared object file: No such file or directory
> Without it, the tty version of Dyalog APL will not function properly.
> Please install libtinfo or libncurses.
> 
> Dyalog APL could not initialise.
> ```
> 
> In `18.2` `libncurses` was required by the binary, so `autoPatchelfHook` took care of it. However in `19.0` they probably changed it to load `libnurses` dynamically using `dlopen` which can't be auto-detected with `autoPatchefHook`. I had to use `--add-needed` with the normal `dyalog` binary to make it work, but I didn't know what `dyalog.rt` was so I didn't do anything with it.
> 
> Note: in `19.0` a new binary named `dyalogc` appeared, however I don't know where it's used, so I don't know what I should do with it. Might have to ask around for it.

thanks for taking the time to outline how you came to that conlcusion im sure that will help me in the future. Sorry for forgetting to close this its closed now
