From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 12:36:55 +0000
Message-ID: <346968.c2399728726@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399728726
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the community darwin builder, `aarch64-darwin`.  However, I don't think the linker is crashing.  If I run it in a shell, the failing command seems to be:

```
$ openssl sha256 -binary source/libiconv.xcodeproj/project.pbxproj
Killed: 9
```

This seems to be from `pkgs/os-specific/darwin/xcode-project-check-hook/setup-hook.sh:    hash=$(openssl "$hashType" -binary "$sourceRoot/$xcodeProject/project.pbxproj" | base64)`.

Also:

```
[nix-shell:~/nixpkgs]$ which openssl
/nix/store/7l1sw0303mnia33xk8b6ripmqzpigb16-openssl-3.3.2-bin/bin/openssl

[nix-shell:~/nixpkgs]$ openssl
Killed: 9
```
