From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Thu, 26 Jun 2025 15:49:14 +0000
Message-ID: <419026.c3008955635@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3008955635
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably better to use patchelf instead like some existing usages? The following has been working for me on aarch64-linux:
```nix
jetbrains-clion = prev.jetbrains.clion.overrideAttrs (old: {
  postFixup = ''
    ${old.postFixup}
    patchelf --replace-needed libxml2.so.2 libxml2.so $out/clion/bin/lldb/linux/*/lib/liblldb.so
  '';
});

jetbrains-rust-rover = prev.jetbrains.rust-rover.overrideAttrs (old: {
  postFixup = ''
    ${old.postFixup}
    patchelf --replace-needed libxml2.so.2 libxml2.so $out/rust-rover/bin/lldb/linux/*/lib/liblldb.so
  '';
});
```
