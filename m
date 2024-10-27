From: "qlexqndru" <qlexqndru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use fingerprint for reader `10a5:9800`
Date: Sun, 27 Oct 2024 09:45:54 +0000
Message-ID: <324624.c2439930168@nixpkgs.nixlore.dev>
In-Reply-To: <324624@nixpkgs.nixlore.dev>
References: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624#issuecomment-2439930168
X-GitHub-Login: qlexqndru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, for me what worked was this, I defined the pkgs:

    fprintd-tod
    libfprint-2-tod1-goodix-550a 
    
Then the services:

    services.fprintd.enable = true;

    services.fprintd.tod = {
        enable = true;
        driver = pkgs.libfprint-2-tod1-goodix-550a;
    };

Then it just worked. There was no need for anything extra. Not sure if something changed with nix or pkgs. 

I use a:
-  Lenovo ThinkPad E14 Gen 5 

and driver: 
- 27c6:550a Shenzhen Goodix Technology Co.,Ltd. FingerPrint
