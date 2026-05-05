From: "nic11" <nic11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing extra tools for Ark in Plasma 6
Date: Tue, 05 May 2026 11:50:55 +0000
Message-ID: <311240.c4378920276@nixpkgs.nixlore.dev>
In-Reply-To: <311240@nixpkgs.nixlore.dev>
References: <311240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311240#issuecomment-4378920276
X-GitHub-Login: nic11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll drop it here in case someone else would stumble upon this.

**Make sure you have `unar` in your `"$PATH"`, but not `unrar-wrapper`!** Otherwise you get a warning saying "The archive is empty or Ark could not open its content." with no files listed. If you have both, Ark will prefer `unrar` from `unrar-wrapper` over `unar`.

After some troubleshooting, I found the reason:
```
QT_LOGGING_RULES="ark.*.debug=true" ark /path/to.rar
...
ark.kerfuffle: Executing "/nix/store/jwjkxs9jcmvhg4m337rqkijg3mx13b26-unrar-wrapper-1.0.0/bin/unrar" QList("vt", "-v", "/path/to.rar") within directory "/home/user"
```

When invoked manually:
```
$ /nix/store/jwjkxs9jcmvhg4m337rqkijg3mx13b26-unrar-wrapper-1.0.0/bin/unrar vt -v /path/to.rar
usage: unrar_wrapper [-h] [-o {+,-,r}] [-p PASSWORD] {l,lt,lta,lb,t,v,vt,vta,vb,x} archive [rest ...]
unrar_wrapper: error: unrecognized arguments: -v
```

When I tried running the Arch version via podman, it worked just fine. Turns out, the reason was:
1. I had an explicit list of allowed nonfree packages
2. When I used `comma` to drop into the shell with `unrar` (`, -s unrar`) it preferred `unrar-wrapper` which is just a wrapper around `unar`: [nix package](https://search.nixos.org/packages?channel=25.11&query=unrar&show=unrar-wrapper), [repo](https://github.com/openSUSE/unrar_wrapper)
