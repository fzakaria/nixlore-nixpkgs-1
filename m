From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Pass self when overriding Python
Date: Thu, 15 Aug 2024 02:50:29 +0000
Message-ID: <331746.c2290438677@nixpkgs.nixlore.dev>
In-Reply-To: <331746@nixpkgs.nixlore.dev>
References: <331746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331746#issuecomment-2290438677
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know why this caused any rebuilds at all?

I took a quick look at why it happened to Samba:

Diffing derivations before and after:
`nix-diff /nix/store/niarsxwdjhrnz5h19h80wqw2zncv89xx-samba-4.20.1.drv /nix/store/x44h0f1qlqwnvwmq63hgn0j9fzqrjbh9-samba-4.20.1.drv`:
```
- /nix/store/niarsxwdjhrnz5h19h80wqw2zncv89xx-samba-4.20.1.drv:{out}
+ /nix/store/x44h0f1qlqwnvwmq63hgn0j9fzqrjbh9-samba-4.20.1.drv:{out}
• The input derivation named `wrap-python-hook` differs
  - /nix/store/bxp4rm12i6sgxy4glkkxhh4bj8gswdsb-wrap-python-hook.drv:{out}
  + /nix/store/b2zhcpyxhb0vz7hgfnwhnln4syhbvvww-wrap-python-hook.drv:{out}
  • The environments do not match:
      executable=''
      /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/bin/python3.12/nix/store/vl5j97ch2vjdscsw1gvxkmpk1lr4bwsd-python3-3.12.4/bin/python3.12
  ''
• Skipping environment comparison
```

Looking further at the Python inputs:
`nix-diff $(nix-store --query --deriver /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/bin/python3.12) $(nix-store --query --deriver /nix/store/vl5j97ch2vjdscsw1gvxkmpk1lr4bwsd-python3-3.12.4/bin/python3.12)`
```
- /nix/store/zakf7g0dmhlx4qbvv8h157d9d0k2r591-python3-3.12.4.drv:{out}
+ /nix/store/qcdh27fxgcq91hln1nrx735ilxlzkz0h-python3-3.12.4.drv:{out}
• The input derivation named `libxcrypt-4.4.36` differs
  - /nix/store/y0ik6r07dxvfi9wbdr6z1598dp1chfq0-libxcrypt-4.4.36.drv:{out}
  + /nix/store/kf5fww9m782yvnr43ww0xidafjk5lycd-libxcrypt-4.4.36.drv:{out}
  • The environments do not match:
      configureFlags=''
      --enable-hashes=strong--enable-hashes=all --enable-obsolete-api=glibc --disable-failure-tokens --disable-werror
  ''
• Skipping environment comparison
```
