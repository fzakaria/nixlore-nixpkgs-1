From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Fri, 01 Mar 2024 16:56:14 +0000
Message-ID: <290808.c1973541028@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1973541028
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some progress:
I was able to fix the `configure: error: Invalid SDK or SYSROOT path, dependent framework headers not found` error with the following:

```nix
  # dontConfigure = true;
  configurePhase = ''
    runHook preConfigure

    bash configure --with-xcode-path=$(xcode-select -p)

    runHook postConfigure
  '';
```

Then I ran into an error for a missing "zip" executable which was easy to resolve adding "zip" to "nativeBuildInputs".
The current error is:

```
checking for xattr... [not found]
configure: error: Could not find required tool for XATTR
```
