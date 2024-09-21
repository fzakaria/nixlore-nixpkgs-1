From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Sat, 21 Sep 2024 17:35:41 +0000
Message-ID: <342082.c2365263786@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2365263786
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit more details:

I have an encrypted zfs root with separate swap volume in my pool:
```
zroot             783G   139G   192K  none
zroot/root        749G   139G  57.9G  legacy
zroot/root/home   502G   139G   410G  legacy
zroot/root/nix    189G   139G   189G  legacy
zroot/swap       34.0G   141G  32.4G  -
```

`zroot/swap` is encrypted too, previously that didn't cause any issues. After some recent update I had to remove `/dev/zd0` from `swapDevices` in order to avoid 1-minute delay before ZFS key prompt appears.
