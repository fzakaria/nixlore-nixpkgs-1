From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sun, 21 Jan 2024 11:54:51 +0000
Message-ID: <282361.c1902605296@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902605296
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefossguy what does _/etc/resolv.conf_ point to inside the container?
```console
$ cat /etc/resolv.conf
# This is /run/systemd/resolve/stub-resolv.conf managed by man:systemd-resolved(8).
# Do not edit.
#
# This file might be symlinked as /etc/resolv.conf. If you're looking at
# /etc/resolv.conf and seeing this text, you have followed the symlink.
#
# This is a dynamic resolv.conf file for connecting local clients to the
# internal DNS stub resolver of systemd-resolved. This file lists all
# configured search domains.
#
# Run "resolvectl status" to see details about the uplink DNS servers
# currently in use.
#
# Third party programs should typically not access this file directly, but only
# through the symlink at /etc/resolv.conf. To manage man:resolv.conf(5) in a
# different way, replace this symlink by a static file or a different symlink.
#
# See man:systemd-resolved.service(8) for details about the supported modes of
# operation for /etc/resolv.conf.

nameserver 127.0.0.53
options edns0 trust-ad
search .

$ podman exec -it gitea-govinda sh
/ # nslookup github.com
;; connection timed out; no servers could be reached

/ # nslookup google.com
;; connection timed out; no servers could be reached

/ # ls -l /etc/resolv.conf
-rw-r--r--    1 root     root            39 Jan 21 11:33 /etc/resolv.conf
/ # cat /etc/resolv.conf
search dns.podman
nameserver 10.89.0.1
```
**EDIT 1:** Update after rebooting into a generation which has systemd-resolved disabled, following is the output:
```console
$ podman exec -it gitea-govinda sh
/ # ls -l /etc/resolv.conf
-rw-r--r--    1 root     root            53 Jan 21 12:28 /etc/resolv.conf
/ # cat /etc/resolv.conf
search dns.podman
nameserver 10.89.0.1
options edns0
```
---

> > Use [my nix file](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/services/podman-gitea-govinda.nix) to create a systemd service for the container. (Or just run apache/httpd instead of copying unnecessary lines of code.)
>
> I see [you are specifying a network](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/services/podman-gitea-govinda.nix#L19) in your nix configuration however as far as I can see that network is not managed with Nix (or am I mistaken?).

Yes, the networks get setup by [an "init" service](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/podman-master.nix#L20) which calls [this shell script](https://github.com/thefossguy/dotfiles/blob/12972847123220a039617fec855fb680eebc2c99/.local/scripts/other-common-scripts/podman-initialization.sh). This "init" script [sets up a network](https://github.com/thefossguy/dotfiles/blob/12972847123220a039617fec855fb680eebc2c99/.local/scripts/other-common-scripts/podman-initialization.sh#L65-L67) if one doesn't exist already. (The network name--the entire systemd user service to be honest--is influenced purely by whatever `podman-compose systemd create-unit -f docker-compose.yaml` resulted in **when I was on RHEL 9**.)

> My quick tests on a Nix machine with resolved yield proper DNS resolution using a podman provided RFC1918 address when run without arguments and when creating a network with default parameters (which sets the _DNSEnabled_ flag to true by default, see also the above mentioned man-page, which lists this command to check: `podman network inspect -f {{.DNSEnabled}} <name>`).
```console
$ podman network inspect -f {{.DNSEnabled}} containers_default
true
```
~~I created a test VM with the same config (and enabled systemd-resolved in it) and it works there. But still fails on the physical hardware (Raspberry Pi 4B with PFTF's EFI).~~

**EDIT 2:** I forgot to enable systemd-resolved in the VM. Sorry, my bad! After enabling it, the same DNS issue persists in the VM too. @benaryorg are you interested in replicating my config in a VM? If yes, I'll add a comment (shortly) on the steps. I see you took time to research a lot and I feel guilty about that (but I'm testing my patches as we speak).
