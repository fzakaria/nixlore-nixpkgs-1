From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HUGE output size of `python311Packages.jupyter-server` on Darwin
Date: Wed, 27 Mar 2024 12:15:11 +0000
Message-ID: <299427.c2022624522@nixpkgs.nixlore.dev>
In-Reply-To: <299427@nixpkgs.nixlore.dev>
References: <299427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299427#issuecomment-2022624522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hexa@darwin01> nix-shell -p binutils                                                                                                                                                       ~
these 2 paths will be fetched (0.01 MiB download, 0.08 MiB unpacked):
  /nix/store/5jl0flhj924jz1q1c14j6mi910rg68yn-binutils-wrapper-2.41
  /nix/store/lmxn38yxr97vzk29w7dfi92wgpx11rmi-expand-response-params
copying path '/nix/store/lmxn38yxr97vzk29w7dfi92wgpx11rmi-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/5jl0flhj924jz1q1c14j6mi910rg68yn-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
hexa@darwin01> curl -o favicon.ico https://raw.githubusercontent.com/jupyter-server/jupyter_server/main/jupyter_server/static/favicon.ico                                                  ~
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 32038  100 32038    0     0   163k      0 --:--:-- --:--:-- --:--:--  162k
hexa@darwin01> ls -lah favicon.ico
-rw-r--r--   1 hexa  staff    31K Mar 27 12:13 favicon.ico
[nix-shell:~]$ strip favicon.ico 
hexa@darwin01> ls -lah favicon.ico
-rw-r--r--   1 hexa staff 772M Mar 27 12:13 favicon.ico
```

```
favicon.ico: MS Windows icon resource - 4 icons, 16x16, 32 bits/pixel, 32x32, 32 bits/pixel
favicon.stripped.ico: MS Windows icon resource - 4 icons, 16x16, 60 colors, 12336 planes, 256x256, 32 bits/pixel
