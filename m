From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Thu, 01 May 2025 19:27:14 +0000
Message-ID: <377607.c2845575974@nixpkgs.nixlore.dev>
In-Reply-To: <377607@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#issuecomment-2845575974
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it fails to build with the following error:
```
error: couldn't read `/build/jumpy-0.12.2-vendor/rapier2d-0.18.0/../../src/lib.rs`: No such file or directory (os error 2)
```

Digging into it, it looks like `buildRustPackage` cannot handle building a library definition, for which it needs to go up a directory (or 2 in this case). See also the relevant [`cargo.toml` line](https://github.com/MaxCWhitehead/rapier/blob/29c72c6c282e7c40987c0d0d0ce3089ea019a532/crates/rapier2d/Cargo.toml#L46).

I don´t know how this can be fixed...
