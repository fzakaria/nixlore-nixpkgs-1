From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Sat, 10 May 2025 13:58:53 +0000
Message-ID: <389943.c2868895474@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943#issuecomment-2868895474
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I actually tried it out on chromium:
You can see which features are enabled in `chrome://version`, there, `Command-line Variations` has a base64 encoded json object containing all the info we are interested in.

`chromium --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer`
gave me
```
{"disable-features":"EyeDropper","enable-features":"UkmSamplingRate\u003CUkmSamplingRate,WaylandWindowDecorations,WebRTCPipeWireCapturer","force-fieldtrial-params":"UkmSamplingRate.Sampled_NoSeed_Other:_default_sampling/1","force-fieldtrials":"UkmSamplingRate/Sampled_NoSeed_Other"}
```

`chromium --enable-features=WaylandWindowDecorations --enable-features=WebRTCPipeWireCapturer`
gave me
```
{"disable-features":"EyeDropper","enable-features":"UkmSamplingRate\u003CUkmSamplingRate,WebRTCPipeWireCapturer","force-fieldtrial-params":"UkmSamplingRate.Sampled_NoSeed_Other:_default_sampling/1","force-fieldtrials":"UkmSamplingRate/Sampled_NoSeed_Other"}
```

you can see that indeed, WaylandWindowDecorations was not added.

Unfortunate...

Any ideas?
