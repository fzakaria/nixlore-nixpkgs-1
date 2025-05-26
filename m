From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: render/ui problems with Librewolf
Date: Mon, 26 May 2025 08:09:29 +0000
Message-ID: <408400.c2908914742@nixpkgs.nixlore.dev>
In-Reply-To: <408400@nixpkgs.nixlore.dev>
References: <408400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408400#issuecomment-2908914742
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have reset my default profile. Addon-Menu is visible, but it's still broken: the adress bar does not show anything.
This also happens even with a completly new different clean profile.

```txt
 ❯ librewolf -p test123
JavaScript warning: resource://services-settings/Utils.sys.mjs, line 57: unreachable code after return statement
console.warn: "Access attempt to RS collection \"main/moz-essential-domain-fallbacks\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/remote-permissions\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/url-parser-default-unknown-schemes-interventions\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/anti-tracking-url-decoration\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/query-stripping\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/fingerprinting-protection-overrides\" from local dump was blocked/filtered."
console.error: [Exception... "Component returned failure code: 0x80004001 (NS_ERROR_NOT_IMPLEMENTED) [nsIAppStartup.secondsSinceLastOSRestart]"  nsresult: "0x80004001 (NS_ERROR_NOT_IMPLEMENTED)"  location: "JS frame :: resource:///modules/BrowserGlue.sys.mjs :: _collectStartupConditionsTelemetry :: line 1871"  data: no]
console.warn: "Access attempt to RS collection \"main/third-party-cookie-blocking-exempt-urls\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/hijack-blocklists\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/doh-providers\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-telemetry-v2\" from local dump was blocked/filtered."
JavaScript error: resource://newtab/lib/TelemetryFeed.sys.mjs, line 1402: Error: Failed to load chrome://pocket/content/pktApi.sys.mjs
console.warn: "Access attempt to RS collection \"main/search-config-v2\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-config-overrides-v2\" from local dump was blocked/filtered."
console.error: SearchEngineSelector: "Received empty search configuration!"
console.warn: "Access attempt to RS collection \"main/doh-config\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-config-v2\" from local dump was blocked/filtered."
console.error: SearchEngineSelector: "Received empty search configuration!"
console.error: SearchService: "#init: failure initializing search:" [Exception... "Failed to get engine data from Remote Settings"  nsresult: "0x8000ffff (NS_ERROR_UNEXPECTED)"  location: "JS frame :: resource://gre/modules/SearchEngineSelector.sys.mjs :: getEngineConfiguration :: line 100"  data: no]
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 100: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 100: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 100: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
console.warn: "Access attempt to RS collection \"main/urlbar-persisted-search-terms\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"blocklists/gfx\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/search-categorization\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/message-groups\" from local dump was blocked/filtered."
console.warn: "Access attempt to RS collection \"main/cfr\" from local dump was blocked/filtered."
console.error: WebExtensions: 
  Message: [Exception... "Failed to get engine data from Remote Settings"  nsresult: "0x8000ffff (NS_ERROR_UNEXPECTED)"  location: "JS frame :: resource://gre/modules/SearchEngineSelector.sys.mjs :: getEngineConfiguration :: line 100"  data: no]
  Stack:
    getEngineConfiguration@resource://gre/modules/SearchEngineSelector.sys.mjs:100:24

console.error: SearchSettings: "_write: Could not write to settings file:" (new Error("cannot write without any engine.", "resource://gre/modules/SearchSettings.sys.mjs", 280))
console.error: "about:home startup cache construction failed:" (new TypeError("sectionOrder is undefined", "resource://newtab/data/content/activity-stream.bundle.js", 9793))
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 100: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
```
and when typing into the search/address bar, this is logged:
```txt
console.error: "Search service failed to init"
console.error: (new TypeError("topDocScore is undefined", "resource:///modules/UrlbarProviderInterventions.sys.mjs", 515))
JavaScript error: resource://gre/modules/SearchEngineSelector.sys.mjs, line 100: NS_ERROR_UNEXPECTED: Failed to get engine data from Remote Settings
JavaScript error: resource://gre/modules/SearchService.sys.mjs, line 1309: Error: SearchService failed while it was initializing.
console.error: [Exception... "[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]'[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]' when calling method: [nsISearchService::defaultEngine]"  nsresult: "0x80570021 (NS_ERROR_XPC_JAVASCRIPT_ERROR_WITH_DETAILS)"  location: "JS frame :: resource:///modules/UrlbarView.sys.mjs :: #rowLabel :: line 2367"  data: yes]
JavaScript error: resource://gre/modules/SearchService.sys.mjs, line 1309: Error: SearchService failed while it was initializing.
console.error: [Exception... "[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]'[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]' when calling method: [nsISearchService::defaultEngine]"  nsresult: "0x80570021 (NS_ERROR_XPC_JAVASCRIPT_ERROR_WITH_DETAILS)"  location: "JS frame :: resource:///modules/UrlbarView.sys.mjs :: #rowLabel :: line 2367"  data: yes]
JavaScript error: resource://gre/modules/SearchService.sys.mjs, line 1309: Error: SearchService failed while it was initializing.
console.error: [Exception... "[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]'[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]' when calling method: [nsISearchService::defaultEngine]"  nsresult: "0x80570021 (NS_ERROR_XPC_JAVASCRIPT_ERROR_WITH_DETAILS)"  location: "JS frame :: resource:///modules/UrlbarView.sys.mjs :: #rowLabel :: line 2367"  data: yes]
JavaScript error: resource://gre/modules/SearchService.sys.mjs, line 1309: Error: SearchService failed while it was initializing.
console.error: "Could not record event: " [Exception... "[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]'[JavaScript Error: "SearchService failed while it was initializing." {file: "resource://gre/modules/SearchService.sys.mjs" line: 1309}]' when calling method: [nsISearchService::defaultEngine]"  nsresult: "0x80570021 (NS_ERROR_XPC_JAVASCRIPT_ERROR_WITH_DETAILS)"  location: "JS frame :: resource:///modules/UrlbarController.sys.mjs :: _recordSearchEngagementTelemetry :: line 1082"  data: yes]
```

i have disabled any customization (policies, librewolf settings, profile settings (user.js)).
I am stumped and annoyed why even a completly nix-unmanged profile is bugged
