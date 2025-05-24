From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: use jemalloc hook to fix aarch64-linux
Date: Sat, 24 May 2025 22:35:03 +0000
Message-ID: <410611.c2907243247@nixpkgs.nixlore.dev>
In-Reply-To: <410611@nixpkgs.nixlore.dev>
References: <410611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410611#issuecomment-2907243247
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR fixes the bug I originally encountered. I did find another workaround for the jemalloc spewing `cannot allocate memory in static TLS block`:

```
  env.GLIBC_TUNABLES = "glibc.rtld.optional_static_tls=8096";
  makeWrapperArgs = [
    "--set"
    "GLIBC_TUNABLES"
    "glibc.rtld.optional_static_tls=8096"
  ];
```

But I am not 100% sure what the side effects might be so this is a cleaner way to do things.
