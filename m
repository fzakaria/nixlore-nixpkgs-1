From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: fix loading libpcsclite_real.so.1
Date: Mon, 06 May 2024 13:01:13 +0000
Message-ID: <309552.c2095966876@nixpkgs.nixlore.dev>
In-Reply-To: <309552@nixpkgs.nixlore.dev>
References: <309552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309552#issuecomment-2095966876
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to do this is to use `patchelf` like this:

```
    patchelf $out/bin/age-plugin-yubikey \
      --add-needed libpcsclite_real.so
```

This would avoid wrapping the binary. But after looking a little deeper, it seems like we should probably patch `libpcsclite.so` directly, as other applications seem to be affected by this too.
