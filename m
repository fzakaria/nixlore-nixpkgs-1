From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Fri, 14 Feb 2025 19:03:25 +0000
Message-ID: <380717.c2660065925@nixpkgs.nixlore.dev>
In-Reply-To: <380717@nixpkgs.nixlore.dev>
References: <380717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380717#issuecomment-2660065925
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to give it a try, but then I noticed that it runs on SDL version 1 which unfortunately comes without Wayland support:

```
Starting BlackVoxel...
[1030.3] *** ERROR : SDL library SDL_Init Failled. SDL Report : No available video device
```

On `aarch64-linux` the build fails due to the `-m64` compile flag being used in various makefiles in `src/sc_Squirrel3`. Not sure if non‐x86 support is a priority, though.
