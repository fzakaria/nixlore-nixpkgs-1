From: "andrioli" <andrioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zeronsd: acl permissions, missing mask
Date: Mon, 19 May 2025 13:24:58 +0000
Message-ID: <402359.c2891028905@nixpkgs.nixlore.dev>
In-Reply-To: <402359@nixpkgs.nixlore.dev>
References: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359#issuecomment-2891028905
X-GitHub-Login: andrioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installation (using nixos-anywhere):

```
sudo getfacl /var/lib/zerotier-one/
getfacl: Removing leading '/' from absolute path names
# file: var/lib/zerotier-one/
# owner: root
# group: root
user::rwx
group::---
other::---
```

After initial rebuild-switch from remote host:

```
sudo getfacl /var/lib/zerotier-one/
getfacl: Removing leading '/' from absolute path names
# file: var/lib/zerotier-one/
# owner: root
# group: root
user::rwx
user:zeronsd:--x
group::---
mask::--x
other::---
```

After system reboot:

```
sudo getfacl /var/lib/zerotier-one/
[sudo] password for raraujo:
getfacl: Removing leading '/' from absolute path names
# file: var/lib/zerotier-one/
# owner: root
# group: root
user::rwx
user:zeronsd:--x		#effective:---
group::---
mask::---
other::---
```
