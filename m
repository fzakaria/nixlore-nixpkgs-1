From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: update to 2024-03-10 and enabled tests
Date: Thu, 16 May 2024 20:49:17 +0000
Message-ID: <294911.c2116151517@nixpkgs.nixlore.dev>
In-Reply-To: <294911@nixpkgs.nixlore.dev>
References: <294911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294911#issuecomment-2116151517
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `clipper2` builds just fine on macOS, unfortunately it's not the case with `openscad-unstable` - it builds but tests are failing, the way we initialise off-screen GL contexts seems not to work:

```
  13/1652 Test #1641: relative-output_png_run ......................................***Failed    0.07 sec
Compiling design (CSG Products normalization)...
Normalized CSG tree has 3 elements
CGLChoosePixelFormat() failed: invalid CoreGraphics connection
Can't create OffscreenView: Unable to obtain GL Context.
```

Most tests seem to be failing for this reason.
