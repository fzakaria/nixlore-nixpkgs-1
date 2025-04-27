From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 18:25:12 +0000
Message-ID: <383191.c2833581757@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2833581757
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinkb thanks for that catch; I had already added it in https://github.com/NixOS/nixpkgs/commit/8535c333e8c6ea5a6653a76dee063ef1bd292b03, but it seems I tweaked something the wrong way while updating my package.

Wrapper now contains
```console
PATH=${PATH/':''/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/bin'':'/':'}
PATH='/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/bin'$PATH
-- snip --
PATH=${PATH/':''/nix/store/pijzl7w8sk2ynkbfjahrn3y18n0fa1a8-ffmpeg-7.1.1-bin/bin'':'/':'}
PATH='/nix/store/pijzl7w8sk2ynkbfjahrn3y18n0fa1a8-ffmpeg-7.1.1-bin/bin'$PATH
-- snip --
exec -a "$0" "/nix/store/4894drpqlpyi6cjjc9hc1mvp5ffg89ia-python3.12-whisperx-3.3.2/bin/.whisperx-wrapped"  "$@"
```
