From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: add aarch64 widevine support
Date: Tue, 22 Apr 2025 08:43:17 +0000
Message-ID: <338245.c2820603565@nixpkgs.nixlore.dev>
In-Reply-To: <338245@nixpkgs.nixlore.dev>
References: <338245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338245#issuecomment-2820603565
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently also wanted to get this working on a M2. 

The "Firefox Fix" part in https://gist.github.com/psanford/1f70a0838c308d28478cf27a9b55c43d?permalink_comment_id=5165332 seems to be more up to date.

I'm currently using this override:

```nix
 firefox = super.firefox.overrideAttrs (old: {
   buildCommand =
     old.buildCommand
     + ''
       mkdir -p $out/gmp-widevinecdm/system-installed
       ln -s "${super.widevine-cdm}/share/google/chrome/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so" $out/gmp-widevinecdm/system-installed/libwidevinecdm.so
       ln -s "${super.widevine-cdm}/share/google/chrome/WidevineCdm/manifest.json" $out/gmp-widevinecdm/system-installed/manifest.json
       wrapProgram "$oldExe" \
         --set MOZ_GMP_PATH "$out/gmp-widevinecdm/system-installed"
     '';
 });
```

(as well as setting the options in `about:config` specified in https://github.com/AsahiLinux/widevine-installer/blob/main/conf/gmpwidevine.js)

We already have a mechanism to configure the `pref` things -  `programs.firefox.autoConfig`.

The only thing we'd need in the firefox wrapper would be a way to set `MOZ_GMP_PATH`, ideally through somewhere in `programs.firefox.*`, so it can be nicely combined with other options.
