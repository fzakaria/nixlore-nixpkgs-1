From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: SearchEngines policies not applying
Date: Tue, 11 Mar 2025 17:25:35 +0000
Message-ID: <389026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389026
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm not sure if this started happening before #388153 got in (presumably not given this commit was supposed to fix patches), but I cannot seem to set my `SearchEngines`, using `wrapFirefox`. It does not show any errors in `about:policies#errors`, but does throw errors in the debug console.


### Steps to reproduce

1. Add SearchEngines to `librewolf-unwrapped`
```nix
{pkgs, ...}: 
let 
firefox = pkgs.wrapFirefox pkgs.librewolf-unwrapped {
    extraPolicies = {
          SearchEngines.Add = [
            {
              Name = "SearxNG";
              URLTemplate = "https://search.nezia.dev/search?q={searchTerms}";
              Method = "GET";
              SuggestURLTemplate = "https://search.nezia.dev/autocompleter?q={searchTerms}";
            }
            {
              Name = "Nix Packages";
              Alias = "@np";
              URLTemplate = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";
              Method = "GET";
            }
            {
              Name = "Nix Options";
              Alias = "@no";
              URLTemplate = "https://search.nixos.org/options?channel=unstable&query={searchTerms}";
              Method = "GET";
            }
            {
              Name = "NixOS Wiki";
              Alias = "@nw";
              URLTemplate = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
              Method = "GET";
            }
            {
              Name = "Home Manager Options";
              Alias = "@hmo";
              URLTemplate = "https://home-manager-options.extranix.com/?query={searchTerms}&release=master";
              Method = "GET";
            }
            {
              Name = "ProtonDB";
              Alias = "@pdb";
              URLTemplate = "https://www.protondb.com/search?q={searchTerms}";
              Method = "GET";
            }
            {
              Name = "Noogle";
              Alias = "@ng";
              URLTemplate = "https://noogle.dev/q?term={searchTerms}";
            }
            {
              Name = "GitHub Nix";
              Alias = "@ghn";
              URLTemplate = "https://github.com/search?q=language:nix NOT is:fork {searchTerms}&type=code";
            }
          ];
      };
  };
in {
environment.systemPackages = [firefox];
}
```
2. Turn on logging as per [the official Firefox documentation](https://support.mozilla.org/en-US/kb/debugging-policy-issues)
3. Open the debug console with CTRL+SHIFT+J

### Expected behaviour

The SearchEngines policy should not be throwing console errors, and my search engines should be available.

### Screenshots

_No response_

### Relevant log output

```console
Enterprise Policies: policies.json path = /nix/store/69f0gi266cv4j80v2bjw0j952w5x2wxc-librewolf-136.0-2/lib/librewolf/distribution/policies.json EnterprisePoliciesParent.sys.mjs:610
Enterprise Policies: policies.json content = {"policies":{"3rdparty":{"Extensions":{"addon@darkreader.org":{"automation":{"behavior":"OnOff","enabled":true,"mode":"system"},"changeBrowserTheme":false,"detectDarkTheme":true,"enableForProtectedPages":true,"enabled":true,"enabledByDefault":true,"fetchNews":false,"permissions":["internal:privateBrowsingAllowed"],"previewNewDesign":true},"uBlock0@raymondhill.net":{"adminSettings":{"userSettings":{"advancedUserEnabled":true,"importedLists":["https://raw.githubusercontent.com/laylavish/uBlockOrigin-HUGE-AI-Blocklist/main/list.txt"],"selectedFilterLists":["FRA-0","adguard-cookies","adguard-mobile-app-banners","adguard-other-annoyances","adguard-popup-overlays","adguard-social","adguard-spyware-url","adguard-widgets","easylist","easylist-annoyances","easylist-chat","easylist-newsletters","easylist-notifications","easyprivacy","fanboy-cookiemonster","https://filters.adtidy.org/extension/ublock/filters/3.txt","https://github.com/DandelionSprout/adfilt/raw/master/LegitimateURLShortener.txt","plowe-0","ublock-annoyances","ublock-badware","ublock-cookies-adguard","ublock-cookies-easylist","ublock-filters","ublock-privacy","ublock-quick-fixes","ublock-unbreak","urlhaus-1","https://raw.githubusercontent.com/laylavish/uBlockOrigin-HUGE-AI-Blocklist/main/list.txt"],"uiTheme":"dark","userFiltersTrusted":true}},"advancedSettings":[["userResourcesLocation","https://raw.githubusercontent.com/pixeltris/TwitchAdSolutions/master/video-swap-new/video-swap-new-ublock-origin.js"]],"permissions":["internal:privateBrowsingAllowed"]}}},"DisableAppUpdate":true,"DisableFeedbackCommands":true,"DisableFirefoxStudies":true,"DisablePocket":true,"DisableTelemetry":true,"FirefoxHome":{"Pocket":false,"Snippets":false},"OfferToSaveLogins":false,"OffertosaveloginsDefault":false,"PasswordManagerEnabled":false,"SearchEngines":{"Add":[{"Method":"GET","Name":"SearxNG","SuggestURLTemplate":"https://search.nezia.dev/autocompleter?q={searchTerms}","URLTemplate":"https://search.nezia.dev/search?q={searchTerms}"},{"Alias":"@np","Method":"GET","Name":"Nix Packages","URLTemplate":"https://search.nixos.org/packages?channel=unstable&query={searchTerms}"},{"Alias":"@no","Method":"GET","Name":"Nix Options","URLTemplate":"https://search.nixos.org/options?channel=unstable&query={searchTerms}"},{"Alias":"@nw","Method":"GET","Name":"NixOS Wiki","URLTemplate":"https://wiki.nixos.org/w/index.php?search={searchTerms}"},{"Alias":"@hmo","Method":"GET","Name":"Home Manager Options","URLTemplate":"https://home-manager-options.extranix.com/?query={searchTerms}&release=master"},{"Alias":"@pdb","Method":"GET","Name":"ProtonDB","URLTemplate":"https://www.protondb.com/search?q={searchTerms}"},{"Alias":"@ng","Name":"Noogle","URLTemplate":"https://noogle.dev/q?term={searchTerms}"},{"Alias":"@ghn","Name":"GitHub Nix","URLTemplate":"https://github.com/search?q=language:nix NOT is:fork {searchTerms}&type=code"}],"Default":"SearxNG"},"SearchSuggestEnabled":true}} EnterprisePoliciesParent.sys.mjs:611
Enterprise Policies: Unknown policy: OffertosaveloginsDefault EnterprisePoliciesParent.sys.mjs:168
NS_ERROR_NOT_IMPLEMENTED: Component returned failure code: 0x80004001 (NS_ERROR_NOT_IMPLEMENTED) [nsIAppStartup.secondsSinceLastOSRestart]
    _collectStartupConditionsTelemetry resource:///modules/BrowserGlue.sys.mjs:1880
    BG__onFirstWindowLoaded resource:///modules/BrowserGlue.sys.mjs:1945
    BG_observe resource:///modules/BrowserGlue.sys.mjs:1173
    _delayedStartup chrome://browser/content/browser-init.js:674
BrowserGlue.sys.mjs:1886:15
SearchEngineSelector: Received empty search configuration! SearchEngineSelector.sys.mjs:195:23
Received empty top sites configuration! TopSitesFeed.sys.mjs:992:15
SearchEngineSelector: Received empty search configuration! SearchEngineSelector.sys.mjs:195:23
SearchService: #init: failure initializing search: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
    getEngineConfiguration resource://gre/modules/SearchEngineSelector.sys.mjs:88
SearchService.sys.mjs:1416:23
Received empty top sites configuration! TopSitesFeed.sys.mjs:992:15
Region.sys.mjs: Error fetching region SyntaxError: JSON.parse: unexpected character at line 1 column 1 of the JSON data Region.sys.mjs:409:11
Region.sys.mjs: Failed to fetch region Error: NO_RESULT
    _getRegion resource://gre/modules/Region.sys.mjs:411
Region.sys.mjs:208:11
WebExtensions: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
    getEngineConfiguration resource://gre/modules/SearchEngineSelector.sys.mjs:88
api.js:89
TypeError: topDocScore is undefined
    isActive resource:///modules/UrlbarProviderInterventions.sys.mjs:519
    tryMethod resource:///modules/UrlbarUtils.sys.mjs:2437
    start resource:///modules/UrlbarProvidersManager.sys.mjs:561
    startQuery resource:///modules/UrlbarProvidersManager.sys.mjs:313
UrlbarUtils.sys.mjs:2439:15
Search-one-offs::_rebuild() error: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
    getEngineConfiguration resource://gre/modules/SearchEngineSelector.sys.mjs:88
SearchOneOffs.sys.mjs:394:15
TypeError: topDocScore is undefined
    isActive resource:///modules/UrlbarProviderInterventions.sys.mjs:519
    tryMethod resource:///modules/UrlbarUtils.sys.mjs:2437
    start resource:///modules/UrlbarProvidersManager.sys.mjs:561
    startQuery resource:///modules/UrlbarProvidersManager.sys.mjs:313
UrlbarUtils.sys.mjs:2439:15
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
SearchOneOffs.sys.mjs:394:15
TypeError: topDocScore is undefined
    isActive resource:///modules/UrlbarProviderInterventions.sys.mjs:519
    tryMethod resource:///modules/UrlbarUtils.sys.mjs:2437
    start resource:///modules/UrlbarProvidersManager.sys.mjs:561
    startQuery resource:///modules/UrlbarProvidersManager.sys.mjs:313
UrlbarUtils.sys.mjs:2439:15
Search-one-offs::_rebuild() error: TypeError: engineInfo.engines is undefined
    willHide resource:///modules/SearchOneOffs.sys.mjs:159
SearchOneOffs.sys.mjs:394:15
SearchSettings: _write: Could not write to settings file: Error: cannot write without any engine.
    _write resource://gre/modules/SearchSettings.sys.mjs:280
    task resource://gre/modules/SearchSettings.sys.mjs:211
    _runTask resource://gre/modules/DeferredTask.sys.mjs:341
    _timerCallback resource://gre/modules/DeferredTask.sys.mjs:312
    _timerCallback resource://gre/modules/DeferredTask.sys.mjs:331
    callback resource://gre/modules/DeferredTask.sys.mjs:179
SearchSettings.sys.mjs:318:23
```

This is logging I get when opening librewolf in my terminal: 
```console

console.error: Enterprise Policies:
  Unknown policy: OffertosaveloginsDefault
console.warn: "Access attempt to RS collection \"main/remote-permissions\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/url-parser-default-unknown-schemes-interventions\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/anti-tracking-url-decoration\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/query-stripping\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/fingerprinting-protection-overrides\" from local dump was blocked/filtered."
console.error: ({})
console.warn: "Access attempt to RS collection \"main/third-party-cookie-blocking-exempt-urls\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/hijack-blocklists\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-telemetry-v2\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-config-v2\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-config-overrides-v2\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/newtab-wallpapers-v2\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/top-sites\" from local dump was blocked/filtered."
console.error: SearchEngineSelector: "Received empty search configuration!"
console.error: "Received empty top sites configuration!"
console.warn: "Access attempt to RS collection \"main/search-config-v2\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/top-sites\" from local dump was blocked/filtered."
console.error: SearchEngineSelector: "Received empty search configuration!"
console.error: SearchService: "#init: failure initializing search:" ({})
console.error: "Received empty top sites configuration!"
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 88: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 88: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 88: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 88: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 88: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
console.warn: "Access attempt to RS collection \"main/cookie-banner-rules-list\" from local dump was blocked/filtered."
JavaScript error: resource://gre/modules/SearchService.sys.mjs, line 1297: Error: SearchService failed while it was initializing.
JavaScript error: resource://activity-stream/lib/TopSitesFeed.sys.mjs, line 141: NS_ERROR_XPC_JAVASCRIPT_ERROR_WITH_DETAILS: [JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1297}]'[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1297}]' when calling method: [nsISearchService::defaultEngine]
console.error: Region.sys.mjs: "Error fetching region" (new SyntaxError("JSON.parse: unexpected character at line 1 column 1 of the JSON data", ""))
console.error: Region.sys.mjs: "Failed to fetch region" (new Error("NO_RESULT", "resource://gre/modules/Region.sys.mjs", 411))
console.warn: "Access attempt to RS collection \"blocklists/gfx\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/message-groups\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/cfr\" from local dump was blocked/filtered."
console.error: WebExtensions:
  Message: [Exception... "Failed to get engine data from Remote Settings"  nsresult: "0x8000ffff (NS_ERROR_UNEXPECTED)"  location: "JS frame :: resource://gre/modules/SearchEngineSelector.sys.mjs :: getEngineConfiguration :: line 88"  data: no]
  Stack:
    getEngineConfiguration@resource://gre/modules/SearchEngineSelector.sys.mjs:88:24

console.warn: "Access attempt to RS collection \"main/urlbar-persisted-search-terms\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-categorization\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/url-classifier-skip-urls\" from local dump was blocked/filtered."
JavaScript error: , line 0: SyntaxError: JSON.parse: unexpected end of data at line 1 column 1 of the JSON data
console.error: SearchSettings: "_write: Could not write to settings file:" (new Error("cannot write without any engine.", "resource://gre/modules/SearchSettings.sys.mjs", 280))
^[[120;6uconsole.debug: RemoteSecuritySettings:
  Intermediate Preloading: constructor
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 88: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
```

### Additional context

_No response_

### System metadata

➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nezia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nezia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/nezia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nezia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nezia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers

 @squalus @DominicWrege @fpletz 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389026
