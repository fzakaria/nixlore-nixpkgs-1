From: "GrumpyMeow" <GrumpyMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx file permissions seem to be wrong
Date: Fri, 01 Nov 2024 16:09:13 +0000
Message-ID: <343961.c2452139597@nixpkgs.nixlore.dev>
In-Reply-To: <343961@nixpkgs.nixlore.dev>
References: <343961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343961#issuecomment-2452139597
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have run into the same issue...
```
sh-5.2# ls /var/lib/paperless/index/ -lai
totaal 29228
1454468 drwxr-xr-x 2 root      root          4096  1 nov 16:36 .
1048599 drwxr-xr-x 5 paperless paperless     4096  1 nov 16:52 ..
1454523 -rw-r--r-- 1 root      root          7737  1 nov 16:36 _MAIN_1.toc
1454504 -rwxr-xr-x 1 root      root             0  1 nov 16:35 MAIN_WRITELOCK
1454518 -rw-r--r-- 1 root      root      29911390  1 nov 16:36 MAIN_x2thyvufdbpk6e5d.seg
```
I suspect this is might be caused by running `/var/lib/paperless/paperless-manage` as root-user and not as the paperless user.

I'm hoping this would fix it:
```
cd /var/lib/paperless/
chown -R paperless:paperless *
```
And now running paperless-manage as the paperless-user: 
```
su -m paperless -c "/var/lib/paperless/paperless-manage document_index reindex"
```
