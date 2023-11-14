From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.overrideSDK: propagate SDK override to bintools.
Date: Tue, 14 Nov 2023 13:20:55 +0000
Message-ID: <265139.c1810193076@nixpkgs.nixlore.dev>
In-Reply-To: <265139@nixpkgs.nixlore.dev>
References: <265139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265139#issuecomment-1810193076
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to build `mupdf` (smallest app I could think of) on x86_64-darwin, I get an error when building libdeflate:

What changes did you make to build MuPDF, and how are you building it? MuPDF doesn’t use the SDK stdenv or overrideSDK. To reproduce and diagnose, I need to know what changes were made to test the adapter.

There also appears to be an issue with the MuPDF derivation. xcbuild is added as a build input, but it’s a build tool that is supposed to run during compilation. It should be a native build input. When I tried using the adapter, it failed until I moved it because xcbuild was left referencing a disallowed path. I’ll submit a separate PR for that.

The override doesn’t appear to be working correctly. When I `nix develop` MuPDF with a deployment target of 10.13 and a target SDK of 11.0, `NIX_DEBUG=1 ld` shows the following `platform_version`:

```
  -platform_version
  macos
  10.13
  10.12
```

 It should be 10.13 and 11.0. When linked, the SDK will be set to at least the minimum version, but that’s not correct. It should be the one requested if higher. It’s possible this is an xcbuild issue. Regardless, I’ll dig into it later today.
