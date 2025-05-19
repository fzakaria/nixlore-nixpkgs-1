From: "andrioli" <andrioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zeronsd: acl permissions, missing mask
Date: Mon, 19 May 2025 13:30:51 +0000
Message-ID: <402359.c2891048290@nixpkgs.nixlore.dev>
In-Reply-To: <402359@nixpkgs.nixlore.dev>
References: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359#issuecomment-2891048290
X-GitHub-Login: andrioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I can confirm that after applying your changes proposed on #391231 by using rebuild-switch from remote host the permission got fixed:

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
````

but after a reboot the issue come back:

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

with the error `Error: Permission denied (os error 13)` when starting the service.

If I execute the rebuild-switch the error is fixed, but If I do another reboot the error come back!
