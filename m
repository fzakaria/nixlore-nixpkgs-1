From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics corruption using amd gpu on kernel 6.12.x
Date: Sun, 22 Dec 2024 12:00:37 +0000
Message-ID: <367298.c2558431321@nixpkgs.nixlore.dev>
In-Reply-To: <367298@nixpkgs.nixlore.dev>
References: <367298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367298#issuecomment-2558431321
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to raise this issue because I suffer from some flicking issue on `AMD Ryzen 7 8840HS w/ Radeon 780M Graphics` , too. Occasionally when I'm visiting some pages in Firefox. And I already have 

```nix
{
  boot.kernelParams = [ "amdgpu.dcdebugmask=0x10" ];
}
```

But I think it's more of a driver issue that should be discussed in https://gitlab.freedesktop.org/drm/amd and there is a lot of discussions about this issue. Though it's not completely solved yet.

I don't know if nixpkgs will have any solution for this, especially for this issue occurs occasionally.

For me, reverting to Linux 6.6 is not an option because my `MEDIATEK Corp. Device 7925` requires at least Linux 6.8 to work.
