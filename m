From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: 65 -> 66
Date: Thu, 04 Apr 2024 08:03:47 +0000
Message-ID: <294451.c2036463556@nixpkgs.nixlore.dev>
In-Reply-To: <294451@nixpkgs.nixlore.dev>
References: <294451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294451#issuecomment-2036463556
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadeokondrak are you able to look into this?
There's some kind of problem with Cython that apparently (I've bisected vapoursynth) starts from this [commit](https://github.com/vapoursynth/vapoursynth/commit/9dec3ca6a95c3d73a8d42061804b440c7e41912d) and results in this error:
```
>>> import vapoursynth
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "src/cython/vapoursynth.pyx", line 86, in init vapoursynth
    class VapourSynthVersion(typing.NamedTuple):
TypeError: function() argument 'code' must be code, not str
```
