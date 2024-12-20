From: "Vixenin" <Vixenin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vintagestory depends on insecure package dotnet-runtime-wrapped-7.0.20
Date: Fri, 20 Dec 2024 17:15:27 +0000
Message-ID: <360384.c2557412151@nixpkgs.nixlore.dev>
In-Reply-To: <360384@nixpkgs.nixlore.dev>
References: <360384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360384#issuecomment-2557412151
X-GitHub-Login: Vixenin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vintagesotry upstream is built with dotnet 7 (and has only recently migrated from dotnet 4 which was a very involved process for upstream).
> 
> For now you'll have to allow the insecure exception for dotnet 7.
> 
> There's a thread on the vintagestory forums about dotnet 7: https://www.vintagestory.at/forums/topic/11608-add-net-8-support/#comment-50071
> 
> They may update to a newer dotnet release at some point, but until then, there's nothing else we can do

I just made a wrapper that 'fixed' the issue and forced the dotnet-runtime_8

preFixup = ''
  makeWrapper ${dotnet-runtime_8}/bin/dotnet $out/bin/vintagestory \
    --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
    --set DOTNET_ROOT ${dotnet-runtime_8}/share/dotnet \
    --set DOTNET_ROLL_FORWARD Major \
    --add-flags $out/share/vintagestory/Vintagestory.dll

  makeWrapper ${dotnet-runtime_8}/bin/dotnet $out/bin/vintagestory-server \
    --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
    --set DOTNET_ROOT ${dotnet-runtime_8}/share/dotnet \
    --set DOTNET_ROLL_FORWARD Major \
    --add-flags $out/share/vintagestory/VintagestoryServer.dll

  find "$out/share/vintagestory/assets/" -not -path "*/fonts/*" -regex ".*/.*[A-Z].*" | while read -r file; do
    local filename="$(basename -- "$file")"
    ln -sf "$filename" "''${file%/*}"/"''${filename,,}"
  done
'';
