From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 18:20:55 +0000
Message-ID: <420257.c3009424415@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#issuecomment-3009424415
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess we can leave it for external users but maybe we should drop the team maintenance? It's a third party package after all.

I've also dig a bit deeper into `narsil` because these lines in log caught my attention:
```
- SDL2 sound                              Yes
- SDL sound                               Disabled
```
and it turns out that that it's enabled in the autoconfigure build which we use but it's actually [referring to `SDL2_mixer`](https://github.com/NickMcConnell/NarSil/blob/781c0f9c3b485263c5b56c13e8c9875507306cab/configure.ac#L680). It's also the case for the [cmake build flags](https://github.com/NickMcConnell/NarSil/blob/781c0f9c3b485263c5b56c13e8c9875507306cab/src/cmake/macros/SDL2_Sound.cmake#L5). So these packages actually never depended on `SDL2_sound`, not even optionally.
