From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg using software rendering with nvidia drivers in NixOS unstable.
Date: Sun, 29 Sep 2024 12:23:12 +0000
Message-ID: <345017.c2381336897@nixpkgs.nixlore.dev>
In-Reply-To: <345017@nixpkgs.nixlore.dev>
References: <345017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345017#issuecomment-2381336897
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff that @K900 created before it was merged, I suspect the root problem is this:

```patch
- │  ├─ libglxserver_nvidia.so.1 → libglxserver_nvidia.so.560.35.03
- │  ├─ libglxserver_nvidia.so → libglxserver_nvidia.so.560.35.03
```

The nvidia installer manifest includes that last symlink:
> libglxserver_nvidia.so 0000 GLX_MODULE_SYMLINK extensions/ libglxserver_nvidia.so.560.28.03 MODULE:opengl

So presumably the nvidia xorg driver cannot load the `libglxserver_nvidia` extension, thus breaking libGLX support and causing the problem you're seeing.
