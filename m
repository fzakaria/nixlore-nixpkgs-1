From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Sat, 28 Feb 2026 13:59:15 +0000
Message-ID: <375220.c3977204442@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3977204442
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since 2c659ae7aa25:
- Fix typo in comment
- Add `versionCheckHook`
- Add `meta.downloadPage`
- Rebase on current master

Interdiff
```range-diff
1:  2c659ae7aa25 ! 1:  1628102aec79 crc-reveng: init at 3.0.6
    @@ pkgs/by-name/cr/crc-reveng/package.nix (new)
     +  stdenv,
     +  fetchzip,
     +  lib,
    ++  versionCheckHook,
     +}:
     +stdenv.mkDerivation (finalAttrs: {
     +  name = "crc-reveng";
    @@ pkgs/by-name/cr/crc-reveng/package.nix (new)
     +    hash = "sha256-j/+snFczF0GP492ABvyn/ZIc1JNerD9KJqnfnGA1lak=";
     +  };
     +
    -+  # Upstream has modified versioned releases to replace prebuild binaries
    ++  # Upstream has modified versioned releases to replace prebuilt binaries
     +  # in the past. As we don’t care about the upstream builds, delete the `bin`
     +  # directory so that changes there won’t affect the source hash.
     +  # See: <https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3961416281>
    @@ pkgs/by-name/cr/crc-reveng/package.nix (new)
     +    runHook postInstall
     +  '';
     +
    ++  nativeInstallCheckInputs = [ versionCheckHook ];
    ++  versionCheckProgramArg = "-h";
    ++  doInstallCheck = true;
    ++
     +  meta = {
     +    description = "Arbitrary-precision CRC calculator and algorithm finder";
     +    longDescription = ''
    @@ pkgs/by-name/cr/crc-reveng/package.nix (new)
     +      It comprises powerful input interpretation options. Compliant with Ross Williams' Rocksoft(tm) model of parametrised CRC algorithms.
     +    '';
     +    homepage = "https://reveng.sourceforge.io/";
    ++    downloadPage = "https://sourceforge.net/projects/reveng/files/";
     +    license = lib.licenses.gpl3Plus;
     +    changelog = "https://reveng.sourceforge.io/changes.htm";
     +    maintainers = with lib.maintainers; [
```
