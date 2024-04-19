From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 18:08:40 +0000
Message-ID: <290684.c2067061695@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2067061695
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can probably fix this with a similar approach to qtbase:

```
  # libQt5Core links calls CoreFoundation APIs that call into the system ICU. Binaries linked
  # against it will crash during build unless they can access `/usr/share/icu/icudtXXl.dat`.
  propagatedSandboxProfile = lib.optionalString stdenv.isDarwin ''
    (allow file-read* (subpath "/usr/share/icu"))
  '';
```

#291456 would make that easier
