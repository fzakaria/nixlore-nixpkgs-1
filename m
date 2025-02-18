From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] droidcam-obs: 2.0.2 -> 2.3.4; modernize
Date: Tue, 18 Feb 2025 04:02:27 +0000
Message-ID: <382559.c2664555924@nixpkgs.nixlore.dev>
In-Reply-To: <382559@nixpkgs.nixlore.dev>
References: <382559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382559#issuecomment-2664555924
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the linked issue, this compiles but the plugin doesn't actually work.

I was able to get it to working with these make flags:
```
makeFlags = [
  "LIBOBS_INCLUDES=${obs-studio}/include/obs"
  "FFMPEG_INCLUDES=${lib.getDev ffmpeg}/include"
  "LIBUSBMUXD=libusbmuxd-2.0"
  "LIBIMOBILEDEV=libimobiledevice-1.0"
];
```

It seems that `pkg-config` is also needed in `nativeBuildInputs` now.
