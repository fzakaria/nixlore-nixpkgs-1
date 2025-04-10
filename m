From: "mynery" <mynery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Thu, 10 Apr 2025 04:08:18 +0000
Message-ID: <304751.c2791497234@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2791497234
X-GitHub-Login: mynery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, for me personally, I am stll using the quoted code and updated it via the process described in https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2068011824
It still works exactly as described as an ffmpeg package and I assume that would work for cursor, for whatever reason that needs ffmpeg to begin with.
Also as mentioned by me, making ffmpeg to work in Vivaldi requires a small tweak in the vivaldi package itself, which I would love to see but should not be an issue for other dependencies.
For Vivaldi, I basically did
```
  '' + lib.optionalString proprietaryCodecs ''
    rm opt/${vivaldiName}/lib/libffmpeg.so
    ln -s ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so opt/${vivaldiName}/lib/libffmpeg.so
    ln -s ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so opt/${vivaldiName}/libffmpeg.so.''${version%\.*\.*}
  '' + ''rsion%\.*\.*}
```
With vivaldi-ffmpeg-codecs refering the the package from above.
