From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Wed, 06 Mar 2024 21:38:40 +0000
Message-ID: <290662.c1981833915@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1981833915
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, after lots of troubleshooting, it seems the issue was not with any ccid drivers after all. It was all due to a misconfiguration of the 'PKCS#11' modules database in NixOS 24.05 and due to a wrong choice of web browser (firefox) .... I had to develop the following script that needs to be run just once on the NixOS 24.05 host to activate the eid card reader on the host. It is still strange, because I never needed to run this bash shell script in the debian-latest distrobox container. NixOS makes me jump through more hoops, unfortunately.

```shell
#!/usr/bin/env bash
# Author: Mark Rijckenberg 
# Latest modification date: 2024/3/6
# Prerequisites: NixOS 24.05, chromium browser, ACR38 AC1038-based Smart Card Reader
# Prerequisites: acsccid driver for card reader
# This bash shell script is compatible with NixOS 24.05 and latest version of chromium browser
# This script does NOT work reliably with Firefox browser, nor with the libacr38u drivers
# This script only needs to be run once, not after every reboot of the PC

# kill all open browsers:
killall chromium
killall firefox
eid-nssdb remove
eid-nssdb add
eid-viewer
chromium www.cm.be
# retest eid card reader on www.cm.be using chromium web browser
```
Issue solved, even after multiple reboots afterwards.
