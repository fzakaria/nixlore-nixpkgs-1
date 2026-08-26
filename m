From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Wed, 26 Aug 2026 20:51:21 +0000
Message-ID: <348238.c5430961855@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-5430961855
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In talking with @llakala about the current eval perf of the platforms check, I had the idea that we could declare platforms as a function like this:

```
platform = constraints: with constraints; OR [ isLinux isDarwin ]
```

This declares the same meaning but is no longer dependent on the specific definitions in lib, so it could be substituted with a set of pre-computed values for e.g. `isLinux` instead which might be *much* faster to eval. Of course you could also still plug in the constraints values from lib and work with them as data.
