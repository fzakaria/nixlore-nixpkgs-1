From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 09:39:25 +0000
Message-ID: <318210.c2352439635@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352439635
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why upstream decided to add that "check argv[0]` in the first place.

The API of `libMuseSamplerCoreLib.so` is easy to learn from [MuseScore source code](https://github.com/musescore/MuseScore/blob/v4.4.2/src/framework/musesampler/internal/apitypes.h), which makes it technically simple to use MuseSampler without MuseScore. For example, someone writing a VST plugin could just load `libMuseSamplerCoreLib.so` and use it as a virtual instrument player in any DAW, without MuseScore. I guess that Muse Sounds authors wanted it to be tied to MuseScore, so they made it fail to initialize when loaded into a program with a different name. This is particularly clever against VSTs since a VST can't change argv0 - the user of such a plugin would have to rename their DAW to `mscore`!
