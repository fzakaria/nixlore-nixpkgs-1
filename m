From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Mon, 21 Apr 2025 18:23:27 +0000
Message-ID: <400078.c2819200061@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2819200061
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin error:
```
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Comparison of pixels with allowable error of 300 failed 966 times.
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Reference surface format: SDL_PIXELFORMAT_ABGR8888
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Actual surface format: SDL_PIXELFORMAT_ABGR8888
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: First detected occurrence at position 0,0 with a squared RGB-difference of 63509.
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Reference pixel: R=252 G=2 B=1 A=255
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Actual pixel   : R=0 G=0 B=0 A=255
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Surfaces from failed comparison saved as 'CompareSurfaces0001_TestOutput.bmp' and 'CompareSurfaces0001_Reference.bmp'
2025-04-21 18:14:50.221 testimage[47422:20741284] ERROR: 04/21/25 18:14:50: Assert 'Surface differed from reference by at most 300 in 966 pixels': Failed
```

it builds fine on master (https://hydra.nixos.org/build/294924456), meaning there is a breakage here
