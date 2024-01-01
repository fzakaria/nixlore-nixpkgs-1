From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Mon, 01 Jan 2024 17:06:27 +0000
Message-ID: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been trying to test backblaze.  
I was initially going to report that the --help is made unreadable by inlining paths into the /nix/store:

```
usages:
  /nix/store/4mn5fgz266jk46mfd09kybfzi8dra3v8-backblaze-b2-3.15.0/bin/backblaze-b2 authorize-account
  [-h] [applicationKeyId] [applicationKey]
  /nix/store/4mn5fgz266jk46mfd09kybfzi8dra3v8-backblaze-b2-3.15.0/bin/backblaze-b2 cancel-all-unfinished-large-files
  [-h] bucketName
  /nix/store/4mn5fgz266jk46mfd09kybfzi8dra3v8-backblaze-b2-3.15.0/bin/backblaze-b2 cancel-large-file
```
I would prefer to see:
```
usages:
b2 authorize-account   [-h] [applicationKeyId] [applicationKey]
b2 cancel-all-unfinished-large-files  [-h] bucketName
```

While looking at the doc, I realized that the executable is supposed to be called `b2` https://www.backblaze.com/docs/cloud-storage-command-line-tools .  
I dont understand why we rename it to the annyoingly long  "backblaze-b2" in 
https://github.com/NixOS/nixpkgs/blob/d7c5da1fa12af001be104bdd22582d0ef3e8282d/pkgs/development/tools/backblaze-b2/default.nix#L72

Apparently there is little overlap:
```
➜ nix-locate -r "bin/b2$"
boost-build.out                                 253,936 x /nix/store/6jlklyg279dabfhjhz9h7393zn3i3cl2-boost-build-4.4.1/bin/b2
```

ccing the maintainers:
@hrdinka @kevincox @tomhoule  



## Technical details

unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278098
