From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Sat, 06 Jan 2024 00:26:10 +0000
Message-ID: <278162.c1879453977@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1879453977
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we need to wrap apt-mirror so that it can find wget

```
sudo ./results/apt-mirror/bin/apt-mirror ./results/apt-mirror/etc/apt/mirror.list 
[sudo] password for kirillvr: 
Downloading 152 index files using 20 threads...
Can't exec "wget": No such file or directory at ./results/apt-mirror/bin/apt-mirror line 266.
```

as for `Actually, how could it interact with the standard directories? I think this program is not feasible to NixOS...`

we will just do best we can, right now reading default config from $out/etc seems ok to me
