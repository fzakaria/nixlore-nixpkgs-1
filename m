From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 09:52:23 +0000
Message-ID: <343921.c2367732589@nixpkgs.nixlore.dev>
In-Reply-To: <343921@nixpkgs.nixlore.dev>
References: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921#issuecomment-2367732589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff between your wrapper (green) and mine (red) looks quite innocent:
```diff
1c1
< #!/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/bin/python3.12
---
> #!/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12
8c8
<     "/nix/store/iaf9w5lcj7y4ja7sv0ps4662y0x89hb3-wyoming-satellite-1.2.0/bin/wyoming-satellite"
---
>     "/nix/store/pdbrj0j34g9v9a8ldp3ff05fsx256nsh-wyoming-satellite-1.2.0/bin/wyoming-satellite"
13,24c13,24
<         "/nix/store/iaf9w5lcj7y4ja7sv0ps4662y0x89hb3-wyoming-satellite-1.2.0/lib/python3.12/site-packages",
<         "/nix/store/8hs9yi1hm8c4ljdsfbxfgn2g4jq21xvb-python3.12-pyring-buffer-1.0.0/lib/python3.12/site-packages",
<         "/nix/store/x2plm0b4x70942i6gx28w2049rd61kd7-python3.12-wyoming-1.5.4/lib/python3.12/site-packages",
<         "/nix/store/gz7yqn19qw107h75zjpsr08ygp28kfrh-python3.12-zeroconf-0.132.2/lib/python3.12/site-packages",
<         "/nix/store/z1p20b8z0gxgvd5zh7c4ynm602ma5na6-python3.12-ifaddr-0.2.0/lib/python3.12/site-packages",
<         "/nix/store/nam03flx5c84n6xbja6crrziwn8ypyq5-python3.12-webrtc-noise-gain-1.2.4/lib/python3.12/site-packages",
<         "/nix/store/lz55m43vsn2lggnpf8q7s2w0s4b8d0ra-python3.12-pysilero-vad-1.0.0/lib/python3.12/site-packages",
<         "/nix/store/wigx5inak1i9556y67bh4n43x7677a7a-python3.12-numpy-1.26.4/lib/python3.12/site-packages",
<         "/nix/store/kx27k2c32k7bvaqzai4cdgw10y41pyny-python3.12-onnxruntime-1.18.1/lib/python3.12/site-packages",
<         "/nix/store/jg14vv6923rcnkagsy7vlcpv2k2lysd5-python3.12-coloredlogs-15.0.1/lib/python3.12/site-packages",
<         "/nix/store/nqsxjp72316rgy8p39ifsahj75g9zh87-python3.12-humanfriendly-10.0/lib/python3.12/site-packages",
<         "/nix/store/32q6cvqyhfk7jxhpk2csr8xfxcd20dhw-python3.12-packaging-24.1/lib/python3.12/site-packages",
---
>         "/nix/store/pdbrj0j34g9v9a8ldp3ff05fsx256nsh-wyoming-satellite-1.2.0/lib/python3.12/site-packages",
>         "/nix/store/x8f1kjmiqchgjgb7y3bqdv5v91739a73-python3.12-pyring-buffer-1.0.0/lib/python3.12/site-packages",
>         "/nix/store/5hdmy5m19ipg4nkvp4wn8vkcal3rp65h-python3.12-wyoming-1.5.4/lib/python3.12/site-packages",
>         "/nix/store/m6dff33fbs89718rvp1lyiv7brhjqpnz-python3.12-zeroconf-0.133.0/lib/python3.12/site-packages",
>         "/nix/store/c9dlc971dzbd7n1m0xpjgbivaj9wkh2y-python3.12-ifaddr-0.2.0/lib/python3.12/site-packages",
>         "/nix/store/1zqq5dlb2d6z3l4d7yfpi5bdyxnqpy8n-python3.12-webrtc-noise-gain-1.2.4/lib/python3.12/site-packages",
>         "/nix/store/kzwfg91i9lqr5739swhzvwd6xkx385k1-python3.12-pysilero-vad-2.0.0/lib/python3.12/site-packages",
>         "/nix/store/fvxlmgcjanv8j0qxzxxgxigq1344zn39-python3.12-numpy-1.26.4/lib/python3.12/site-packages",
>         "/nix/store/80wsx8msqh3jv1p70jrpjbdlh1a7pv2s-python3.12-onnxruntime-1.18.1/lib/python3.12/site-packages",
>         "/nix/store/5b1xm6jh9hvy3zzvmfskmb3qb2q56vli-python3.12-coloredlogs-15.0.1/lib/python3.12/site-packages",
>         "/nix/store/dl1xvp74i1rbd8m869a1vjai1c54yci1-python3.12-humanfriendly-10.0/lib/python3.12/site-packages",
>         "/nix/store/zxl97260xfw4pd13jrnkaghkalbin3y5-python3.12-packaging-24.1/lib/python3.12/site-packages",
