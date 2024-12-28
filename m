From: "csears" <csears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [darwin] wireshark: g729 plugin can't find bcg729 dylib despite being a build input
Date: Sat, 28 Dec 2024 12:45:35 +0000
Message-ID: <368806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368806
X-GitHub-Login: csears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running Wireshark installed via nix on macOS, the g729 plugin fails to load because it can't find the bcg729 library in the app bundle's Frameworks directory. This is a packaging issue related to how dylib paths are handled during the macOS app bundle creation, and it persists despite this being fixed upstream.

### Environment
- OS: macOS 15.1.1 (24B91)
- Architecture: arm64 (Apple Silicon)
- wireshark: 4.4.2
- nixpkgs commit: 7cc0bff31a3a705d3ac4fdceb030a17239412210
- Using flakes/nix profile

### Error message
```
Couldn't load plugin 'g729.so': dlopen(/Applications/Wireshark.app/Contents/PlugIns/wireshark/4-0/codecs/g729.so, 0x0002): Library not loaded: @rpath/libbcg729.0.dylib
Referenced from: <D895A357-5794-38E8-8C2D-9E75168225FF> /Applications/Wireshark.app/Contents/PlugIns/wireshark/4-0/codecs/g729.so
Reason: tried: '/Applications/Wireshark.app/Contents/Frameworks/libbcg729.0.dylib' (no such file), '/usr/lib/libbcg729.0.dylib' (no such file, not in dyld cache)
```
### Analysis
This issue was fixed upstream in [Wireshark MR 12434](https://gitlab.com/wireshark/wireshark/-/merge_requests/12434/diffs) by adding special handling for libbcg729 in their app bundle creation script:
```diff
 | sed '1,$s;^ @rpath/libssh; /usr/local/lib/libssh;' \
 | sed '1,$s;^ libbrotli; /usr/local/lib/libbrotli;' \
 | sed '1,$s;^ @loader_path/libbrotli; /usr/local/lib/libbrotli;' \
+| sed '1,$s;^ @rpath/libbcg729; /usr/local/lib/libbcg729;' \
```
Our nixpkgs package has similar dylib path handling for extcap files:
```nix
postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
  local flags=()
  for file in $out/lib/*.dylib; do
    flags+=(-change @rpath/"$(basename "$file")" "$file")
  done

  for file in $out/lib/wireshark/extcap/*; do
    if [ -L "$file" ]; then continue; fi
    echo "$file: fixing dylib references"
    install_name_tool -id "$file" "''${flags[@]}" "$file"
  done
'';
```
But we need to either:
1. Add similar handling for the plugins directory, or
2. Use path rewrites like upstream does

### Current workaround
The issue can be worked around by manually creating the symlink:
```bash
sudo mkdir -p /Applications/Wireshark.app/Contents/Frameworks
sudo ln -s ~/.nix-profile/lib/libbcg729.0.dylib /Applications/Wireshark.app/Contents/Frameworks/
```
But the package should handle this automatically during the build process.

Thanks and let me know if you need any other info!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368806
