From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Sat, 25 Jan 2025 15:27:32 +0000
Message-ID: <356535.c2614002200@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2614002200
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still chasing this up, the legacy package has been added and now with:

```
    hardware.graphics = {
      enable = true;
        intel-compute-runtime-legacy1
      ];
    };
  };
```

OpenCL transcoding works just fine for me on my i5 8500 (UHD 630 iGPU). Interestingly, transcoding performance improved _significantly_ over using VPP. I'm talking, like, a 2x performance boost in transcoding FPS!
