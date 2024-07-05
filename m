From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Containers/toolbox seems broken
Date: Fri, 05 Jul 2024 12:34:26 +0000
Message-ID: <324804.c2210799466@nixpkgs.nixlore.dev>
In-Reply-To: <324804@nixpkgs.nixlore.dev>
References: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804#issuecomment-2210799466
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running stat on the folder, I think shows why : 
```
  File: /home/kenshin/.local/share/containers/storage/overlay/21246c9766d5524c1cf78e884443e7740b3c6a0b1eda1489
972388985f894138
  Size: 4096            Blocks: 8          IO Block: 4096   directory
Device: 259,2   Inode: 89800174    Links: 6
Access: (0700/drwx------)  Uid: (100000/ UNKNOWN)   Gid: (100000/ UNKNOWN)
Access: 2024-04-09 04:24:02.513187682 +0200
Modify: 2024-04-09 04:24:28.203021797 +0200
Change: 2024-04-09 04:24:28.203021797 +0200
 Birth: 2024-04-09 04:24:02.513187682 +0200
```
Here it is owned by an `uid` that is pretty high and not a default user.
