From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grub2
Date: Fri, 04 Oct 2024 04:48:58 +0000
Message-ID: <346264.c2392815652@nixpkgs.nixlore.dev>
In-Reply-To: <346264@nixpkgs.nixlore.dev>
References: <346264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346264#issuecomment-2392815652
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be an issue with `fetchFromSavannah`? https://github.com/NixOS/nixpkgs/blob/f981e40cba3f2d823aa56221eeb1c5f0052fce7e/pkgs/build-support/fetchsavannah/default.nix#L9

I can access https://git.savannah.gnu.org/cgit/gnulib.git just fine just the fetcher fails. Perhaps they changed their API? I can't seem to find any docs on that.

And `gnulib` should be updated, but I am unable to do so due to this error.

```
       >
       > trying https://git.savannah.gnu.org/cgit/gnulib.git/snapshot/gnulib-2dd1a7984c6b3e6056cef7e3f9933e0039c21634.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/vwfm92xmfxz6ss1kgj19zrj8d44v8l21-source.drv'.
```
