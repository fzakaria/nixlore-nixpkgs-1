From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.4.5 -> 2.1.0
Date: Sat, 29 Mar 2025 19:36:30 +0000
Message-ID: <394379.rc2019966055@nixpkgs.nixlore.dev>
In-Reply-To: <394379.patch.bbde7f4c6619@nixpkgs.nixlore.dev>
References: <394379@nixpkgs.nixlore.dev> <394379.patch.bbde7f4c6619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394379#discussion_r2019966055
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix

I've been thinking about how to enable access to the NVML library for Nvidia users.

I think adding this to the postInstall section should do the trick:
```
wrapProgram $out/bin/coolercontrold \
      --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib
```
