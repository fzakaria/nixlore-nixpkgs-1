From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Sat, 06 Apr 2024 09:44:09 +0000
Message-ID: <302059.c2041033128@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2041033128
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I tried out the following, as mentioned in the linked issue:

```
  boot.kernelParams = [
    "initcall_blacklist=simpledrm_platform_driver_init"
  ];
```

And this seems to solve it. Although this way I didn't see any kernel logs on boot, which had me concerned for a second.
