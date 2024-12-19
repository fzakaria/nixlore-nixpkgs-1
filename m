From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Thu, 19 Dec 2024 10:31:27 +0000
Message-ID: <362132.c2553363455@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2553363455
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is triggering a regression on net-tools's `hostname` command. 

Provided you set a domain name and hostname (`networking.hostName`, `networking.domain`), using the scripted networking module (no networkd):

Before:

```
$ hostname -f
${HOSTNAME}.${DOMAINNAME}
``` 

After:

```
$ hostname -f
${HOSTNAME}
```

I'm personally relying on this particular behaviour. I broke it in the past (via a screwup in nsncd), I know other people are also relying on it :D

What would be the correct fix here? ~Enabling myhostname?~

Edit:

It seems like myhostname is set in my nssswitch:

```
~ » cat /etc/nsswitch.conf                                                                                                                                                                                                              
passwd:    files systemd
group:     files [success=merge] systemd
shadow:    files
sudoers:   files

hosts:     mymachines files myhostname dns
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```
