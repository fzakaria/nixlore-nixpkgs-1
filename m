From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: n8n (on aarch64-linux)
Date: Tue, 21 May 2024 13:40:54 +0000
Message-ID: <313388.c2122666376@nixpkgs.nixlore.dev>
In-Reply-To: <313388@nixpkgs.nixlore.dev>
References: <313388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313388#issuecomment-2122666376
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `@sap/hana-client` npm package tries to load some [prebuilt binaries](https://github.com/xiaoxiaoshuo/hana-client/tree/master/prebuilt) and it chooses PowerPC architecture, there are no prebuilts for aarch64.
```
FATAL ERROR: A fatal error occurred during install.
.../hana-client/prebuilt/linuxppc64-gcc48/hana-client.node: ELF file data encoding not little-endian
```

~~I assume we can't do anything about this, should we remove aarch64 from platforms/mark as broken on aarch64?~~
