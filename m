From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.22.1 -> 1.22.2
Date: Mon, 09 Sep 2024 15:15:44 +0000
Message-ID: <339891.c2338401904@nixpkgs.nixlore.dev>
In-Reply-To: <339891@nixpkgs.nixlore.dev>
References: <339891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339891#issuecomment-2338401904
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed the case for the Go part:

```
[nix-shell:~/Projects/nixpkgs]$ diffoscope result-{linux,darwin}
--- result-linux
+++ result-darwin
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 67        	Blocks: 1          IO Block: 131072 symbolic link
│  Device: 0,34	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/    ma27)   Gid: (  100/   users)
│  
│ -Modify: 2024-09-09 15:01:09.139538140 +0000
│ +Modify: 2024-09-09 15:02:32.101870342 +0000
│   --- result-linux/github.com
├── +++ result-darwin/github.com
│ ├── file list
│ │ @@ -85,15 +85,14 @@
│ │  magiconair
│ │  mailru
│ │  markbates
│ │  mattn
│ │  meilisearch
│ │  mholt
│ │  microcosm-cc
│ │ -microsoft
│ │  miekg
│ │  minio
│ │  mitchellh
│ │  modern-go
│ │  mrjones
│ │  mschoch
│ │  msteinert
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │  
│ │ +  Size: 152       	Blocks: 11         IO Block: 131072 directory
│ │ -  Size: 153       	Blocks: 11         IO Block: 131072 directory
│ │  Device: 0,35	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │  
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │   --- result-linux/github.com/Microsoft
│ ├── +++ result-darwin/github.com/Microsoft
│ │ ├── file list
│ │ │ @@ -1 +1,2 @@
│ │ │ +go-mssqldb
│ │ │  go-winio
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ -  Size: 3         	Blocks: 1          IO Block: 131072 directory
│ │ │ +  Size: 4         	Blocks: 1          IO Block: 131072 directory
│ │ │  Device: 0,35	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 4         	Blocks: 1          IO Block: 131072 directory
│ │ │ -  Size: 3         	Blocks: 1          IO Block: 131072 directory
│ │ │  Device: 0,35	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ ├── stat {}
│ │ @@ -1,7 +1,7 @@
│ │  
│ │ -  Size: 153       	Blocks: 11         IO Block: 131072 directory
│ │ +  Size: 152       	Blocks: 11         IO Block: 131072 directory
│ │  Device: 0,35	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │  
│ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```

(basically `Microsoft` vs `microsoft`).

So it indeed may be worth a try to do what Sandro suggested.

---

Regarding the frontend part: I couldn't reproduce the original hash on two different Darwin machines.
@techknowlogick do you still have the store-path for hash `sha256-gXBBiDIIS0aW6qK37HcF0AuJOliblinznRVXoo6DV1s=
` in your store? If so, please post the differences ot the current path (can be determined using `diffoscope`).
