From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Fri, 27 Sep 2024 23:10:38 +0000
Message-ID: <344298.c2380260623@nixpkgs.nixlore.dev>
In-Reply-To: <344298@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#issuecomment-2380260623
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted to test the tool on my side.

There seems to be some issue with the tmp folder, config file for hostapd and a missing library :

<pre lang=nix>
/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1
❯ /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer

                     .__
  ____ _____  ______ |  |__ _____    _____   _____   ___________
_/ __ \\__  \ \____ \|  |  \\__  \  /     \ /     \_/ __ \_  __ \
\  ___/ / __ \|  |_> >   Y  \/ __ \|  Y Y  \  Y Y  \  ___/|  | \/
 \___  >____  /   __/|___|  (____  /__|_|  /__|_|  /\___  >__|
     \/     \/|__|        \/     \/      \/      \/     \/

                        Now with more fast travel than a next-gen Bethesda game. >:D

                             Version:  1.14.1
                            Codename:  Final Frontier
                              Author:  @s0lst1c3
                             Contact:  gabriel<<at>>transmitengage.com

usage: eaphammer [-h] [--cert-wizard [{create,import,interactive,list,dh}] | --list-templates |
                 --create-template | --delete-template | --bootstrap | --creds | --pmkid |
                 --eap-spray | --hostile-portal | --captive-portal-server-only |
                 --captive-portal] [--debug] [--lhost LHOST] [-i INTERFACE] [-e ESSID]
                 [-b BSSID] [-c CHANNEL] [--hw-mode HW_MODE] [--cloaking {none,full,zeroes}]
                 [--auth {open,wpa-psk,wpa-eap,owe,owe-transition,owe-psk}]
                 [--pmf {disable,enable,require}] [--karma] [--essid-stripping {\r,\n,\t,\x20}]
                 [--mac-whitelist MAC_WHITELIST] [--mac-blacklist MAC_BLACKLIST]
                 [--ssid-whitelist SSID_WHITELIST] [--ssid-blacklist SSID_BLACKLIST] [--loud]
                 [--known-beacons] [--known-ssids-file KNOWN_SSIDS_FILE]
                 [--known-ssids KNOWN_SSIDS [KNOWN_SSIDS ...]] [--channel-width MGhz]
                 [--wpa-passphrase WPA_PASSPHRASE] [--capture-wpa-handshakes {yes,no}]
                 [--psk-capture-file PSK_CAPTURE_FILE] [--auth-alg {shared,open,both}]
                 [--wpa-version {1,2}] [--transition-bssid OWE_TRANSITION_BSSID]
                 [--transition-ssid OWE_TRANSITION_SSID] [--autocrack]
                 [--negotiate {balanced,speed,weakest,gtc-downgrade,manual}]
                 [--remote-cracking-rig server:port] [--wordlist WORDLIST] [--name NAME]
                 [--description DESCRIPTION] [--author AUTHOR] [--add-download-form]
                 [--dl-form-message DL_FORM_MESSAGE] [--lport LPORT] [--payload PAYLOAD]
                 [--portal-template PORTAL_USER_TEMPLATE] [--pivot] [-I iface_n [iface_n ...]]
                 [--user-list USER_LIST] [--password PASSWORD]

[!] Please specify a valid PHY interface using the --interface flag

[!] Use -h or --help to display a list of basic options.
[!] Use -hh or --advanced-help to display full list of extended options.

❯ /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0

                     .__
  ____ _____  ______ |  |__ _____    _____   _____   ___________
_/ __ \\__  \ \____ \|  |  \\__  \  /     \ /     \_/ __ \_  __ \
\  ___/ / __ \|  |_> >   Y  \/ __ \|  Y Y  \  Y Y  \  ___/|  | \/
 \___  >____  /   __/|___|  (____  /__|_|  /__|_|  /\___  >__|
     \/     \/|__|        \/     \/      \/      \/     \/

                        Now with more fast travel than a next-gen Bethesda game. >:D

                             Version:  1.14.1
                            Codename:  Final Frontier
                              Author:  @s0lst1c3
                             Contact:  gabriel<<at>>transmitengage.com

[?] Am I root?
[*] Checking for rootness...
[!] not root, just really drunk.
[!] EAPHammer must be run as root: aborting.
❯ sudo /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0
[sudo] password for kenshin:
Traceback (most recent call last):
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/eaphammer", line 4, in <module>
    import cert_wizard
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/cert_wizard/__init__.py", line 1, in <module>
    from cert_wizard.core import import_cert
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/cert_wizard/core.py", line 1, in <module>
    import cert_wizard.cert_utils as cert_utils
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/cert_wizard/cert_utils.py", line 8, in <module>
    from settings.settings import settings
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/settings/__init__.py", line 1, in <module>
    from settings.settings import settings
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/settings/settings.py", line 5, in <module>
    import settings.paths
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/settings/paths.py", line 34, in <module>
    TMP_DIR = os.path.join(os.environ['TMPDIR'])
                           ~~~~~~~~~~^^^^^^^^^^
  File "<frozen os>", line 714, in __getitem__
KeyError: 'TMPDIR'
❯ sudo TMPDIR=$(mktemp -d) /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0

                     .__
  ____ _____  ______ |  |__ _____    _____   _____   ___________
_/ __ \\__  \ \____ \|  |  \\__  \  /     \ /     \_/ __ \_  __ \
\  ___/ / __ \|  |_> >   Y  \/ __ \|  Y Y  \  Y Y  \  ___/|  | \/
 \___  >____  /   __/|___|  (____  /__|_|  /__|_|  /\___  >__|
     \/     \/|__|        \/     \/      \/      \/     \/

                        Now with more fast travel than a next-gen Bethesda game. >:D

                             Version:  1.14.1
                            Codename:  Final Frontier
                              Author:  @s0lst1c3
                             Contact:  gabriel<<at>>transmitengage.com

[?] Am I root?
[*] Checking for rootness...
[*] I AM ROOOOOOOOOOOOT
[*] Root privs confirmed! 8D
[*] Saving current iptables configuration...
[*] Reticulating radio frequency splines...

[*] Using nmcli to tell NetworkManager not to manage wlp1s0...

100%|██████████████████████████████████████████████████████████████| 1/1 [00:01<00:00,  1.00s/it]

[*] Success: wlp1s0 no longer controlled by NetworkManager.
Traceback (most recent call last):
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/eaphammer", line 1218, in <module>
    reap_creds()
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/eaphammer", line 770, in reap_creds
    hostapd.start()
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/core/hostapd.py", line 40, in start
    self.libhostapd = ctypes.cdll.LoadLibrary(self.lib_path)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/ctypes/__init__.py", line 460, in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/ctypes/__init__.py", line 379, in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/local/hostapd-eaphammer/hostapd/libhostapd-eaphammer.so: cannot open shared object file: No such file or directory
❯ steam-run /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer

                     .__
  ____ _____  ______ |  |__ _____    _____   _____   ___________
_/ __ \\__  \ \____ \|  |  \\__  \  /     \ /     \_/ __ \_  __ \
\  ___/ / __ \|  |_> >   Y  \/ __ \|  Y Y  \  Y Y  \  ___/|  | \/
 \___  >____  /   __/|___|  (____  /__|_|  /__|_|  /\___  >__|
     \/     \/|__|        \/     \/      \/      \/     \/

                        Now with more fast travel than a next-gen Bethesda game. >:D

                             Version:  1.14.1
                            Codename:  Final Frontier
                              Author:  @s0lst1c3
                             Contact:  gabriel<<at>>transmitengage.com

usage: eaphammer [-h] [--cert-wizard [{create,import,interactive,list,dh}] | --list-templates |
                 --create-template | --delete-template | --bootstrap | --creds | --pmkid |
                 --eap-spray | --hostile-portal | --captive-portal-server-only |
                 --captive-portal] [--debug] [--lhost LHOST] [-i INTERFACE] [-e ESSID]
                 [-b BSSID] [-c CHANNEL] [--hw-mode HW_MODE] [--cloaking {none,full,zeroes}]
                 [--auth {open,wpa-psk,wpa-eap,owe,owe-transition,owe-psk}]
                 [--pmf {disable,enable,require}] [--karma] [--essid-stripping {\r,\n,\t,\x20}]
                 [--mac-whitelist MAC_WHITELIST] [--mac-blacklist MAC_BLACKLIST]
                 [--ssid-whitelist SSID_WHITELIST] [--ssid-blacklist SSID_BLACKLIST] [--loud]
                 [--known-beacons] [--known-ssids-file KNOWN_SSIDS_FILE]
                 [--known-ssids KNOWN_SSIDS [KNOWN_SSIDS ...]] [--channel-width MGhz]
                 [--wpa-passphrase WPA_PASSPHRASE] [--capture-wpa-handshakes {yes,no}]
                 [--psk-capture-file PSK_CAPTURE_FILE] [--auth-alg {shared,open,both}]
                 [--wpa-version {1,2}] [--transition-bssid OWE_TRANSITION_BSSID]
                 [--transition-ssid OWE_TRANSITION_SSID] [--autocrack]
                 [--negotiate {balanced,speed,weakest,gtc-downgrade,manual}]
                 [--remote-cracking-rig server:port] [--wordlist WORDLIST] [--name NAME]
                 [--description DESCRIPTION] [--author AUTHOR] [--add-download-form]
                 [--dl-form-message DL_FORM_MESSAGE] [--lport LPORT] [--payload PAYLOAD]
                 [--portal-template PORTAL_USER_TEMPLATE] [--pivot] [-I iface_n [iface_n ...]]
                 [--user-list USER_LIST] [--password PASSWORD]

[!] Please specify a valid PHY interface using the --interface flag

[!] Use -h or --help to display a list of basic options.
[!] Use -hh or --advanced-help to display full list of extended options.

❯ steam-run /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0

                     .__
  ____ _____  ______ |  |__ _____    _____   _____   ___________
_/ __ \\__  \ \____ \|  |  \\__  \  /     \ /     \_/ __ \_  __ \
\  ___/ / __ \|  |_> >   Y  \/ __ \|  Y Y  \  Y Y  \  ___/|  | \/
 \___  >____  /   __/|___|  (____  /__|_|  /__|_|  /\___  >__|
     \/     \/|__|        \/     \/      \/      \/     \/

                        Now with more fast travel than a next-gen Bethesda game. >:D

                             Version:  1.14.1
                            Codename:  Final Frontier
                              Author:  @s0lst1c3
                             Contact:  gabriel<<at>>transmitengage.com

[?] Am I root?
[*] Checking for rootness...
[!] not root, just really drunk.
[!] EAPHammer must be run as root: aborting.
❯ steam-run 'sudo /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0'
/nix/store/1nsf9wxjq334mfkgd6l510raqv8b1ljd-steam-run: line 25: /home/kenshin/opensource/nixpkgs/sudo /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0: No such file or directory
❯ sudo steam-run  /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0
Traceback (most recent call last):
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/eaphammer", line 4, in <module>
    import cert_wizard
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/cert_wizard/__init__.py", line 1, in <module>
    from cert_wizard.core import import_cert
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/cert_wizard/core.py", line 1, in <module>
    import cert_wizard.cert_utils as cert_utils
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/cert_wizard/cert_utils.py", line 8, in <module>
    from settings.settings import settings
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/settings/__init__.py", line 1, in <module>
    from settings.settings import settings
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/settings/settings.py", line 5, in <module>
    import settings.paths
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/settings/paths.py", line 34, in <module>
    TMP_DIR = os.path.join(os.environ['TMPDIR'])
                           ~~~~~~~~~~^^^^^^^^^^
  File "<frozen os>", line 714, in __getitem__
KeyError: 'TMPDIR'
❯ sudo TMPDIR=$(mktemp -d) steam-run  /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/bin/eaphammer --interface wlp1s0

                     .__
  ____ _____  ______ |  |__ _____    _____   _____   ___________
_/ __ \\__  \ \____ \|  |  \\__  \  /     \ /     \_/ __ \_  __ \
\  ___/ / __ \|  |_> >   Y  \/ __ \|  Y Y  \  Y Y  \  ___/|  | \/
 \___  >____  /   __/|___|  (____  /__|_|  /__|_|  /\___  >__|
     \/     \/|__|        \/     \/      \/      \/     \/

                        Now with more fast travel than a next-gen Bethesda game. >:D

                             Version:  1.14.1
                            Codename:  Final Frontier
                              Author:  @s0lst1c3
                             Contact:  gabriel<<at>>transmitengage.com

[?] Am I root?
[*] Checking for rootness...
[*] I AM ROOOOOOOOOOOOT
[*] Root privs confirmed! 8D
[*] Saving current iptables configuration...
[*] Reticulating radio frequency splines...

[*] Using nmcli to tell NetworkManager not to manage wlp1s0...

100%|██████████████████████████████████████████████████████████████| 1/1 [00:01<00:00,  1.00s/it]

[*] Success: wlp1s0 no longer controlled by NetworkManager.
Traceback (most recent call last):
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/eaphammer", line 1218, in <module>
    reap_creds()
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/eaphammer", line 770, in reap_creds
    hostapd.start()
  File "/nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/core/hostapd.py", line 40, in start
    self.libhostapd = ctypes.cdll.LoadLibrary(self.lib_path)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/ctypes/__init__.py", line 460, in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/ctypes/__init__.py", line 379, in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: /nix/store/c2xgzyb3q3zmqx4jigqpq1dcbrj5f21l-eaphammer-1.14.1/share/eaphammer/local/hostapd-eaphammer/hostapd/libhostapd-eaphammer.so: cannot open shared object file: No such file or directory
</pre>

Here is the patch I used :
```diff
diff --git a/settings/paths.py b/settings/paths.py
index 99da7b0..a7dbced 100644
--- a/settings/paths.py
+++ b/settings/paths.py
@@ -31,7 +31,7 @@ LOG_DIR = os.path.join(ROOT_DIR, 'logs')
 RUN_DIR = os.path.join(ROOT_DIR, 'run')
 SCRIPT_DIR = os.path.join(ROOT_DIR, 'scripts')
 DB_DIR = os.path.join(ROOT_DIR, 'db')
-TMP_DIR = os.path.join(ROOT_DIR, 'tmp')
+TMP_DIR = os.path.join(os.environ['TMPDIR'])
 WORDLIST_DIR = os.path.join(ROOT_DIR, 'wordlists')
 LOCAL_DIR = os.path.join(ROOT_DIR, 'local')
 HOSTAPD_DIR = os.path.join(LOCAL_DIR, 'hostapd-eaphammer', 'hostapd')
```
Patching `ROOT_DIR` broke too much stuff, maybe the best to try and solve that would be to patch `HOSTAPD_DIR` to point to the nix store path of `hostapd-eaphammer`.
