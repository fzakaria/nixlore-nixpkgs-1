From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sat, 28 Nov 2026 02:48:02 +0000
Message-ID: <582335.rc4725122947@nixpkgs.nixlore.dev>
In-Reply-To: <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4725122947
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128024802.5PeA8P8ChjO-0LSmO2KCfiqhyCtOrl_jxXEr1O-R1KY@z>

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -61,6 +69,22 @@ stdenv.mkDerivation (
> [...]
> +        --replace-fail 't3-chrome-headless-shell' '${browserProfileName}' \
> +        --replace-fail '/**/tools/chrome-headless-shell/*/*/chrome-headless-shell' \
> +                       '${browser.browser}/libexec/chromium/chromium'
> +
> +      substituteInPlace apps/server/src/cli/browser.ts \
> +        --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
> +                       'const browser = Option.some("${lib.getExe browser}");'
>      '';

Read `T3CODE_BROWSER_PATH` (and optional `T3CODE_BROWSER_APPARMOR_PATH` for Chromium's canonical ELF) at runtime, falling back to upstream behavior when unset.
```suggestion
    ''
    + lib.optionalString stdenv.hostPlatform.isLinux ''
      substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
        --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
                       'const executable = process.env.T3CODE_BROWSER_PATH || path.join(installRoot, release.version, executableName);'

      # Key the AppArmor profile by the canonical browser store path at runtime so
      # setup tracks wrapper overrides and updates without rebuilding unwrapped.
      substituteInPlace apps/server/src/preview/PreviewBrowserHost.ts \
        --replace-fail 'export const APPARMOR_PROFILE_PATH = "/etc/apparmor.d/t3-chrome-headless-shell";' \
                       'const nixBrowserAppArmorPath = process.env.T3CODE_BROWSER_APPARMOR_PATH || process.env.T3CODE_BROWSER_PATH;
const nixBrowserProfileName = nixBrowserAppArmorPath ? `t3-nix-''${nixBrowserAppArmorPath.split("/")[3] ?? "browser"}` : "t3-chrome-headless-shell";
export const APPARMOR_PROFILE_PATH = `/etc/apparmor.d/''${nixBrowserProfileName}`;' \
        --replace-fail 'profile t3-chrome-headless-shell /**/tools/chrome-headless-shell/*/*/chrome-headless-shell flags=(unconfined) {' \
                       'profile ''${nixBrowserProfileName} ''${nixBrowserAppArmorPath || "/**/tools/chrome-headless-shell/*/*/chrome-headless-shell"} flags=(unconfined) {' \
        --replace-fail 'include if exists <local/t3-chrome-headless-shell>' \
                       'include if exists <local/''${nixBrowserProfileName}>'

      substituteInPlace apps/server/src/cli/browser.ts \
        --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
                       'const browser = env.T3CODE_BROWSER_PATH ? Option.some(env.T3CODE_BROWSER_PATH) : yield* installedBrowser(baseDirPath);'
    '';
```
