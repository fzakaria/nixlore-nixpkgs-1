From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] Build failure: ffmpeg_7-full
Date: Sat, 24 Aug 2024 13:30:14 +0000
Message-ID: <335351.c2308396302@nixpkgs.nixlore.dev>
In-Reply-To: <335351@nixpkgs.nixlore.dev>
References: <335351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335351#issuecomment-2308396302
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ohhh, darwin. Right.
> 
> Not sure whether we want to bother backporting that. I don't think it's worth it personally.

It's failing at `make: *** [tests/fate/filter-audio.mak:209: tests/data/hls-list.m3u8] Error 134` for aarch64-darwin.

### x86_64 stripped errors: 
```
libavdevice/avfoundation.m:765:41: error: must use 'enum' tag to refer to type 'AVMediaType'
static NSArray* getDevicesWithMediaType(AVMediaType mediaType) {
                                        ^
                                        enum 
libavdevice/avfoundation.m:816:50: error: incompatible integer to pointer conversion sending 'enum AVMediaType' to parameter of type 'NSString *' [-Wint-conversion]
    return [AVCaptureDevice devicesWithMediaType:mediaType];
                                                 ^~~~~~~~~
libavdevice/avfoundation.m:829:54: error: incompatible pointer to integer conversion passing 'NSString *const' to parameter of type 'enum AVMediaType' [-Wint-conversion]
    NSArray *devices       = getDevicesWithMediaType(AVMediaTypeVideo);
                                                     ^~~~~~~~~~~~~~~~
libavdevice/avfoundation.m:830:54: error: incompatible pointer to integer conversion passing 'NSString *const' to parameter of type 'enum AVMediaType' [-Wint-conversion]
    NSArray *devices_muxed = getDevicesWithMediaType(AVMediaTypeMuxed);
                                                     ^~~~~~~~~~~~~~~~
libavdevice/avfoundation.m:865:43: error: incompatible pointer to integer conversion passing 'NSString *const' to parameter of type 'enum AVMediaType' [-Wint-conversion]
        devices = getDevicesWithMediaType(AVMediaTypeAudio);
                                          ^~~~~~~~~~~~~~~~
libavdevice/avfoundation.m:989:52: error: incompatible pointer to integer conversion passing 'NSString *const' to parameter of type 'enum AVMediaType' [-Wint-conversion]
        NSArray *devices = getDevicesWithMediaType(AVMediaTypeAudio);
                                                   ^~~~~~~~~~~~~~~~
libavdevice/avfoundation.m:1002:52: error: incompatible pointer to integer conversion passing 'NSString *const' to parameter of type 'enum AVMediaType' [-Wint-conversion]
        NSArray *devices = getDevicesWithMediaType(AVMediaTypeAudio);
                                                   ^~~~~~~~~~~~~~~~

make: *** [ffbuild/common.mak:87: libavdevice/avfoundation.o] Error 1
```

# Hydra Links: 
- All Darwin Builds: https://hydra.nixos.org/eval/1808445?filter=ffmpeg&compare=1808430&full=

hope that helps @Atemu.
