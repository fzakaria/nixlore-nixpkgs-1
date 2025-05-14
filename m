From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Wed, 14 May 2025 01:01:01 +0000
Message-ID: <404242.c2878330513@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#issuecomment-2878330513
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![image](https://private-user-images.githubusercontent.com/53050011/442273473-ccd2c1e6-3d0d-4b82-a51c-3f5bdb0d025d.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDcxODQyMTgsIm5iZiI6MTc0NzE4MzkxOCwicGF0aCI6Ii81MzA1MDAxMS80NDIyNzM0NzMtY2NkMmMxZTYtM2QwZC00YjgyLWE1MWMtM2Y1YmRiMGQwMjVkLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA1MTQlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNTE0VDAwNTE1OFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTBjYTk2NDg1YTE3MmQyNjA1MmU0ODMxNzc5MzFkNGE4OWViYzgyYTQxZDU0YzRhMTc0ODQ0OTczNmMxZjc3MmEmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.ASMRcOrQZ9XzoUwb31jWzwma7F3SgRfApjyI5dn0h0g)
> 
> Is it my computer, or does it spawn with devTools opened?

After exploring the source code, I managed to find this: https://github.com/scalar/scalar/blob/cd0722d74e9d1a1d0fe0ed72a797b94f7e7dd419/projects/scalar-app/src/main/index.ts#L113

So I thought about patching it, and it worked! But I don't believe it's the best approach haha, what do you think?
```nix
  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt/scalar $out/bin

    cp -r opt/Scalar/* $out/opt/scalar/

    # Extract app.asar to patch it
    mkdir -p $out/opt/scalar/resources/app
    asar extract $out/opt/scalar/resources/app.asar $out/opt/scalar/resources/app

    # Patch the main JavaScript file to disable DevTools
    # Replace is.dev check with false
    find $out/opt/scalar/resources/app -type f -name "*.js" -exec sed -i 's/is\.dev/false/g' {} \;

    makeWrapper ${lib.getExe electron} $out/bin/scalar \
      --add-flags "$out/opt/scalar/resources/app"

    # Install all icons in their specific resolutions
    mkdir -p $out/share/icons/hicolor
    cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/

    runHook postInstall
  '';
```
