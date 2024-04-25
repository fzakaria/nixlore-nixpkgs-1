From: "FERNANDOHYDE" <FERNANDOHYDE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RimSort
Date: Thu, 25 Apr 2024 16:47:48 +0000
Message-ID: <304832.c2077731666@nixpkgs.nixlore.dev>
In-Reply-To: <304832@nixpkgs.nixlore.dev>
References: <304832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304832#issuecomment-2077731666
X-GitHub-Login: FERNANDOHYDE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I ran it, and it's almost working. Autodetect for relevant directories worked fine and it sees my installed mods but it's complaining it cant find the linux executable. 

```[S_API] SteamAPI_Init(): Loaded '/home/dan/.local/share/Steam/linux64/steamclient.so' OK.
Setting breakpad minidump AppID = 294100
SteamInternal_SetMinidumpSteamID:  Caching Steam ID:  76561198081310117 [API loaded no]
Process SteamworksGameLaunch-1:
Traceback (most recent call last):
  File "/nix/store/d52dp74fm0r2rkcckfnf1qhmzzls8b2y-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/utils/generic.py", line 120, in launch_game_process
    subprocess.CREATE_NEW_PROCESS_GROUP
AttributeError: module 'subprocess' has no attribute 'CREATE_NEW_PROCESS_GROUP'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/multiprocessing/process.py", line 314, in _bootstrap
    self.run()
  File "/nix/store/d52dp74fm0r2rkcckfnf1qhmzzls8b2y-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/utils/steam/steamworks/wrapper.py", line 228, in run
    launch_game_process(
  File "/nix/store/d52dp74fm0r2rkcckfnf1qhmzzls8b2y-rimsort-0-unstable-2024-04-20/lib/python3.11/site-packages/app/utils/generic.py", line 124, in launch_game_process
    p = subprocess.Popen(
        ^^^^^^^^^^^^^^^^^
  File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/lib/python3.11/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/home/dan/.local/share/Steam/steamapps/common/RimWorld/RimWorldLinux
```
"RimWorldLinux" being the name of the executable, which is present in that dir and can be used to launch the game.
