From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 10 Mar 2024 12:18:25 +0000
Message-ID: <285233.c1987207633@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1987207633
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I override `xdg-open` with `mimeo`, but it doesn't build after these changes, any hints?

```console
error: builder for '/nix/store/9n5q34m3yriy55yldzx22arjfpfp9bnk-xdg-utils-1.2.1.drv' failed with exit code 5;
       last 10 log lines:
       > [resholve context] RESHOLVE_INPUTS=/nix/store/8xanhmwi20ikas8mf0map1kjza0g78i0-dbus-1.14.10/bin:/nix/store/mb488rr560vq1xnl10hinnyfflcrd51n-coreutils-9.4/bin:/nix/store/320v66ili0mwnyrxj3dwbxm0z8ndkbw7-gnugrep-3.11/bin:/nix/store/q7kq0naays5251ihghw0ccsz39id7kk5-gnused-4.9/bin:/nix/store/vh06xwq3x81n0500z16r6yiixgrchkk8-net-tools-2.10/bin:/nix/store/25k31gp9q0479awkb5z8qjl88j96pk75-glib-2.78.4-bin/bin:/nix/store/n557l343qfrwkzljfqdv30y7k1g1q40m-xdg-utils-1.2.1/bin
       > [resholve context] RESHOLVE_INTERPRETER=/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash
       > [resholve context] RESHOLVE_KEEP='$KDE_SESSION_VERSION $browser env:$command'
       > [resholve context] /nix/store/af6r4a8smq7j3szi0wfsjawb8h12nb37-resholve-0.9.1/bin/resholve --overwrite bin/xdg-open
       >   exec -a "$0" "/nix/store/c6ny37x7yk6hy3hd9217silmjlh90b70-mimeo-2023/bin/.mimeo-wrapped"  "$@"
       >                ^
       > '/nix/store/n557l343qfrwkzljfqdv30y7k1g1q40m-xdg-utils-1.2.1/bin/xdg-open':15: Unexpected absolute command path.
       >
       > Next step: keep, fix, or pre-patch/substitute it.
       > /nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9n5q34m3yriy55yldzx22arjfpfp9bnk-xdg-utils-1.2.1.drv'.
```
       
 Here's how I override it to then add to `home.packages`:
 
```nix
{
  xdg-mimeo = pkgs.xdg-utils.overrideAttrs (old: {
    postInstall = ''
      cp ${pkgs.mimeo}/bin/mimeo $out/bin/xdg-open
    '' + old.postInstall;
  });
}
```

Doesn't seem different than the current `mimiSupport`, but I'm wondering if anyone is using that with these changes 🤔
