From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Sat, 18 Nov 2023 22:53:57 +0000
Message-ID: <264410.c1817669798@nixpkgs.nixlore.dev>
In-Reply-To: <264410@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#issuecomment-1817669798
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ldd` shows that all the dependencies of .so weren't patched 

```
	libgusb.so.2 => not found
	libgio-2.0.so.0 => not found
	libgobject-2.0.so.0 => not found
	libglib-2.0.so.0 => not found
	libusb-1.0.so.0 => not found
```

Switched to `autoPatchelfHook` and put the deps in `buildInputs` so `autoPatchelfHook` will find them`
