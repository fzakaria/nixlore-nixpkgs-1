From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Sat, 01 Mar 2025 15:17:47 +0000
Message-ID: <375043.r2652496556@nixpkgs.nixlore.dev>
In-Reply-To: <375043@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#pullrequestreview-2652496556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks. I reviewed the new upstream changes and they look okay as well: https://github.com/brailcom/speechd/compare/0.12.0-rc4...0.12.0

I also finally gotten around to testing it. Unfortunately, it appears that it causes a regression compared to `HEAD^^^` with Orca in GNOME VM. The following is logged into the console upon enabling _Screen Reader_ in the _accessibility menu_:

```
Mar 01 15:16:01 nixos gst-plugin-scan[2602]: pygobject initialization failed: could not import gobject (error was: ModuleNotFoundError("No module named 'gi'"))
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 96, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, settings.speechServerInfo)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 77, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     raise RuntimeError(f"ERROR: No speech server for factory: {module_name}")
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: RuntimeError: ERROR: No speech server for factory: speechdispatcherfactory
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: During handling of the above exception, another exception occurred:
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 102, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, None)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 71, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _speechserver = factory.SpeechServer.get_speech_server()
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: TypeError: SpeechServer.get_speech_server() missing 1 required positional argument: 'info'
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 96, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, settings.speechServerInfo)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 77, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     raise RuntimeError(f"ERROR: No speech server for factory: {module_name}")
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: RuntimeError: ERROR: No speech server for factory: speechdispatcherfactory
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: During handling of the above exception, another exception occurred:
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 102, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, None)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 71, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _speechserver = factory.SpeechServer.get_speech_server()
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: TypeError: SpeechServer.get_speech_server() missing 1 required positional argument: 'info'
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 96, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, settings.speechServerInfo)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 77, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     raise RuntimeError(f"ERROR: No speech server for factory: {module_name}")
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: RuntimeError: ERROR: No speech server for factory: speechdispatcherfactory
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: During handling of the above exception, another exception occurred:
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 102, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, None)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 71, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _speechserver = factory.SpeechServer.get_speech_server()
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: TypeError: SpeechServer.get_speech_server() missing 1 required positional argument: 'info'
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 96, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, settings.speechServerInfo)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 77, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     raise RuntimeError(f"ERROR: No speech server for factory: {module_name}")
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: RuntimeError: ERROR: No speech server for factory: speechdispatcherfactory
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: During handling of the above exception, another exception occurred:
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: Traceback (most recent call last):
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 102, in init
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _init_speech_server(module_name, None)
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:   File "/nix/store/pr9yjcpjzlirzkmx7iijp90kz9fcv0cs-orca-47.3/lib/python3.12/site-packages/orca/speech.py", line 71, in _init_speech_server
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:     _speechserver = factory.SpeechServer.get_speech_server()
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]:                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Mar 01 15:16:02 nixos orca-autostart.desktop[2572]: TypeError: SpeechServer.get_speech_server() missing 1 required positional argument: 'info'
```
