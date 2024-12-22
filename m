From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 22 Dec 2024 14:10:30 +0000
Message-ID: <367370.c2558469355@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2558469355
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional messages of interest dug out from the log:
```
Dec 22 10:08:48 wireguard-wg2-peer--<hash>--post-stop[248561]: RTNETLINK answers: No such process
Dec 22 10:08:48 systemd[1]: systemd-sysctl.service: Deactivated successfully.
Dec 22 10:08:48 systemd[1]: Stopped Apply Kernel Variables.
Dec 22 10:08:48 systemd[1]: run-credentials-systemd\x2dsysctl.service.mount: Deactivated successfully.
Dec 22 10:08:48 systemd[1]: wireguard-wg2-peer-<hash>.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Dec 22 10:08:48 systemd[1]: wireguard-wg2-peer-<hash>.service: Failed with result 'exit-code'.
```
I have some additional errors of the form:
```
Failed to read credential for wireguard key (PresharedKey=), ignoring assignment: No such file or directory
```
and:
```
<same second timestamp> systemd-networkd[]: wg2: Failed to resolve host 'example.com:51820', ignoring: Name or service not known
<same second timestamp> systemd-networkd[]: eno2: Configuring with /etc/systemd/network/40-eno2.network.
<same second timestamp> systemd[1]: Starting Network Name Resolution...
```
```
wireguard-wg2-start[] RTNETLINK answers: File exists
systemd[1]: wireguard-wg2.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
```
I'm not certain which errors are the most sailent here; apologies I don't have a solid reproducer for what went wrong. For now I've set `networking.wireguard.useNetworkd = true;` and things are working again for now.
