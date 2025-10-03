From: "moritz-meier" <moritz-meier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Fri, 03 Oct 2025 14:00:26 +0000
Message-ID: <381032.c3365793291@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#issuecomment-3365793291
X-GitHub-Login: moritz-meier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, i dont understand it. Why can i do this in the sandbox: `echo "foobar" > $out/foo.txt` but not from a FHS spawned in the sandbox?

```
fhsScript = writeShellScript "fhs-script" ''
    findmnt /nix/store

    echo "foobar" > $out/foo-fhs.txt
    ls -lah $out/
'';

...

installPhase = ''
    runHook preInstall

    mkdir $out

    findmnt /nix/store

    echo "foobar" > $out/foo.txt
    ls -lah $out/

    fhs ${fhsScript}

    runHook postInstall
'';
```

gives me `... fhs-script: line 4: ...  Read-only file system`

the only difference i can find is that `findmnt` in the sandbox gives me something like

```
/nix/store ...   btrfs  rw,relatime,seclabel,ss
```
whereas in the FHS i get:

```
/nix/store .... btrfs  ro,nosuid,nodev,relatime,seclabel
```
