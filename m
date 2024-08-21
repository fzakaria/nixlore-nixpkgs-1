From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Wed, 21 Aug 2024 23:31:56 +0000
Message-ID: <334826.c2303292414@nixpkgs.nixlore.dev>
In-Reply-To: <334826@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#issuecomment-2303292414
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what's the diff between the original runscript and the mutated transcript?

@SomeoneSerge It's an interesting question, but before #268199, there was no easy way to override the container build process.

Here's the result obtained by cherry-picking #334789 and adding the following lines at the bottom of `singularity-tools.bulidImage` container build commands:
```
            stat img/.singularity.d/runscript
            diff -u ${runScriptFile} img/.singularity.d/runscript || true
```

The stat result is as follows:

```
  File: img/.singularity.d/runscript
  Size: 97              Blocks: 8          IO Block: 4096   regular file
Device: 254,0   Inode: 35254       Links: 1
Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/ UNKNOWN)
Access: 2024-08-21 23:24:56.307000000 +0000
Modify: 2024-08-21 23:24:56.216000000 +0000
Change: 2024-08-21 23:24:56.216000000 +0000
 Birth: 2024-08-21 23:24:56.216000000 +0000
```

And the content has not been modified (the diff is empty).
