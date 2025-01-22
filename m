From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Wed, 22 Jan 2025 21:00:04 +0000
Message-ID: <349469.c2608257616@nixpkgs.nixlore.dev>
In-Reply-To: <349469@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#issuecomment-2608257616
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you comment on the failed nixpkgs-review packages ? are failurs present on master already ? I find surprising that jupyterhub is impacted. lacus seems to directly depend on playwright @fabaff . can we fix it in PR or followup PR ?

@teto jupyterhub is broken in master for independent reasons. But right now all packages that depends on playwright+chromium should fail in master. Playwright uses chromium from nixpkgs and chromium was updated to latest version as a result it doesn't work with playwright because of new headless mode that supported by playwright from version 1.49

Example of the problem this https://github.com/NixOS/nixpkgs/pull/375005

build log https://cache.nixos.org/log/4pqd1na1ci7gwn6lgzry4yaxhp9af6cb-python3.12-django-filingcabinet-0-unstable-2024-11-15.drv
```
E           playwright._impl._errors.TargetClosedError: BrowserType.launch: Target page, context or browser has been closed
E           Browser logs:
E           
E           <launching> /nix/store/xk1a4d0dxprcvhrippsh6bxwvnxk60wk-playwright-browsers/chromium-1134/chrome-linux/chrome --disable-field-trial-config --disable-background-networking --disable-background-timer-throttling --disable-backgrounding-occluded-windows --disable-back-forward-cache --disable-breakpad --disable-client-side-phishing-detection --disable-component-extensions-with-background-pages --disable-component-update --no-default-browser-check --disable-default-apps --disable-dev-shm-usage --disable-extensions --disable-features=ImprovedCookieControls,LazyFrameLoading,GlobalMediaControls,DestroyProfileOnBrowserClose,MediaRouter,DialMediaRouteProvider,AcceptCHFrame,AutoExpandDetailsElement,CertificateTransparencyComponentUpdater,AvoidUnnecessaryBeforeUnloadCheckSync,Translate,HttpsUpgrades,PaintHolding,PlzDedicatedWorker --allow-pre-commit-input --disable-hang-monitor --disable-ipc-flooding-protection --disable-popup-blocking --disable-prompt-on-repost --disable-renderer-backgrounding --force-color-profile=srgb --metrics-recording-only --no-first-run --enable-automation --password-store=basic --use-mock-keychain --no-service-autorun --export-tagged-pdf --disable-search-engine-choice-screen --unsafely-disable-devtools-self-xss-warnings --headless=old --hide-scrollbars --mute-audio --blink-settings=primaryHoverType=2,availableHoverTypes=2,primaryPointerType=4,availablePointerTypes=4 --no-sandbox --user-data-dir=/build/playwright_chromiumdev_profile-hqmPJl --remote-debugging-pipe --no-startup-window
E           <launched> pid=1388
E           [pid=1388][err] Old Headless mode has been removed from the Chrome binary. Please use the new Headless mode (https://developer.chrome.com/docs/chromium/new-headless) or the chrome-headless-shell which is a standalone implementation of the old Headless mode (https://developer.chrome.com/blog/chrome-headless-shell).
E           [pid=1388][err] 
E           Call log:
E           <launching> /nix/store/xk1a4d0dxprcvhrippsh6bxwvnxk60wk-playwright-browsers/chromium-1134/chrome-linux/chrome --disable-field-trial-config --disable-background-networking --disable-background-timer-throttling --disable-backgrounding-occluded-windows --disable-back-forward-cache --disable-breakpad --disable-client-side-phishing-detection --disable-component-extensions-with-background-pages --disable-component-update --no-default-browser-check --disable-default-apps --disable-dev-shm-usage --disable-extensions --disable-features=ImprovedCookieControls,LazyFrameLoading,GlobalMediaControls,DestroyProfileOnBrowserClose,MediaRouter,DialMediaRouteProvider,AcceptCHFrame,AutoExpandDetailsElement,CertificateTransparencyComponentUpdater,AvoidUnnecessaryBeforeUnloadCheckSync,Translate,HttpsUpgrades,PaintHolding,PlzDedicatedWorker --allow-pre-commit-input --disable-hang-monitor --disable-ipc-flooding-protection --disable-popup-blocking --disable-prompt-on-repost --disable-renderer-backgrounding --force-color-profile=srgb --metrics-recording-only --no-first-run --enable-automation --password-store=basic --use-mock-keychain --no-service-autorun --export-tagged-pdf --disable-search-engine-choice-screen --unsafely-disable-devtools-self-xss-warnings --headless=old --hide-scrollbars --mute-audio --blink-settings=primaryHoverType=2,availableHoverTypes=2,primaryPointerType=4,availablePointerTypes=4 --no-sandbox --user-data-dir=/build/playwright_chromiumdev_profile-hqmPJl --remote-debugging-pipe --no-startup-window
E             - <launched> pid=1388
E             - [pid=1388][err] Old Headless mode has been removed from the Chrome binary. Please use the new Headless mode (https://developer.chrome.com/docs/chromium/new-headless) or the chrome-headless-shell which is a standalone implementation of the old Headless mode (https://developer.chrome.com/blog/chrome-headless-shell).
E             - [pid=1388][err]
```
