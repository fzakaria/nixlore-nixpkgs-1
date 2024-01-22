From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Mon, 22 Jan 2024 09:49:15 +0000
Message-ID: <279426.c1903619456@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1903619456
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe I didn't comment clearly, it was done as a workaround that without it the insync doesn't work properly, causing the "/etc/mtab" weird error (see #282841).
> > I really don't know why it happens, since Insync is a blackbox 3rd binary that is super annoying to debug.
> 
> i thought some of the other changes were important -- perhaps not.
> 
> something like this i think would be better
> 
> ```shell
> if [[ $1 == "start" ]]; then
>         no_deamon=0
>         for var in "$@"
>         do
>                 if [[ $var == --no-daemon ]]; then
>                         no_deamon=1
>                         break
>                 fi
>         done
>         if (($no_deamon == 0)); then
>                 echo "some message about /etc/mtab and pass in --no-deamon" >&2
>         fi
> fi
> 
> exec /path/to/program "$@"
> ```

The desktop file would run it without saving its output:

```
$ cat result/share/applications/insync.desktop 
[Desktop Entry]
Version=1.0
Type=Application
Name=Insync
GenericName=Insync
Comment=Launch Insync
Icon=insync
Categories=Network;
Exec=insync start
TryExec=insync
Terminal=false
```

Again, I guess I just didn't document all the details why I did so.
